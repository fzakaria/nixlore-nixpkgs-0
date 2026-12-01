From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomi: 1.11.0 -> 1.13.0
Date: Tue, 01 Dec 2026 03:05:41 +0000
Message-ID: <595920.patch.2ba70755adf6@nixpkgs.nixlore.dev>
In-Reply-To: <595920@nixpkgs.nixlore.dev>
References: <595920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595920/commits/2ba70755adf698271bf07758e6051682a3b8bf51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index fde88582bc81..136774c8da30 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomi";
-  version = "1.11.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "babarot";
     repo = "gomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Jd5Yx5Gl1INo4dx6H7p/fQ4G/k4+4ULGcmzsJdQ5bI=";
+    hash = "sha256-iJidB0NX0bifGsh8q7HM5J2mOP9/1OU5H8c8wP+vnI8=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   subPackages = [ "." ];
 
   # Add version information fetched from the repository to ldflags.
-  # https://github.com/babarot/gomi/blob/v1.11.0/.goreleaser.yaml#L20-L22
+  # https://github.com/babarot/gomi/blob/v1.13.0/.goreleaser.yaml#L20-L22
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
   ];
