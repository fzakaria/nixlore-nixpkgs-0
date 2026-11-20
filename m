From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomi: 1.10.1 -> 1.11.0
Date: Fri, 20 Nov 2026 17:20:40 +0000
Message-ID: <590927.patch.ee55049ec794@nixpkgs.nixlore.dev>
In-Reply-To: <590927@nixpkgs.nixlore.dev>
References: <590927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590927/commits/ee55049ec7942e564a107abf8e3b00db7ec04b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index fbfb1af1cc28..fde88582bc81 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomi";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "babarot";
     repo = "gomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ihj3HDMNGi/4w3fwQbIzc4b41SUyZI/Qvnp5z8RqLY=";
+    hash = "sha256-6Jd5Yx5Gl1INo4dx6H7p/fQ4G/k4+4ULGcmzsJdQ5bI=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -24,12 +24,12 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-H0OTcWW7xn5QU6dYXT3XpZMJelSAcSqMT/msRiwm2Us=";
+  vendorHash = "sha256-V2K9N7lbQuhk2bbRO0rGr3D/EV5Z34u2N8qbW4OhfwI=";
 
   subPackages = [ "." ];
 
   # Add version information fetched from the repository to ldflags.
-  # https://github.com/babarot/gomi/blob/v1.10.1/.goreleaser.yaml#L20-L22
+  # https://github.com/babarot/gomi/blob/v1.11.0/.goreleaser.yaml#L20-L22
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
   ];
