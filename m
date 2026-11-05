From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomi: 1.7.0 -> 1.10.1
Date: Thu, 05 Nov 2026 09:54:00 +0000
Message-ID: <583547.patch.be8bbe4aa424@nixpkgs.nixlore.dev>
In-Reply-To: <583547@nixpkgs.nixlore.dev>
References: <583547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583547/commits/be8bbe4aa424c980f84c1c51ed058ffbf906385d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 5084956b8b5c..fbfb1af1cc28 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomi";
-  version = "1.7.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "babarot";
     repo = "gomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A+87VtBeBjDkBIiIEaw5p72UsvlI4PMInBoWLOZYy8E=";
+    hash = "sha256-0ihj3HDMNGi/4w3fwQbIzc4b41SUyZI/Qvnp5z8RqLY=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -24,12 +24,12 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-IqK9xLBQsDGgAoYPMNeaeWT2Cstk7bFud76jJATFssU=";
+  vendorHash = "sha256-H0OTcWW7xn5QU6dYXT3XpZMJelSAcSqMT/msRiwm2Us=";
 
   subPackages = [ "." ];
 
   # Add version information fetched from the repository to ldflags.
-  # https://github.com/babarot/gomi/blob/v1.7.0/.goreleaser.yaml#L20-L22
+  # https://github.com/babarot/gomi/blob/v1.10.1/.goreleaser.yaml#L20-L22
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
   ];
