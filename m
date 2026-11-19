From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchard: 0.56.1 -> 0.58.0
Date: Thu, 19 Nov 2026 08:07:26 +0000
Message-ID: <590272.patch.30657acc02e6@nixpkgs.nixlore.dev>
In-Reply-To: <590272@nixpkgs.nixlore.dev>
References: <590272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590272/commits/30657acc02e6da2b5b7f3842183b9faba949e8b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orchard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orchard/package.nix b/pkgs/by-name/or/orchard/package.nix
index f48de66fba1d..772f4231b06e 100644
--- a/pkgs/by-name/or/orchard/package.nix
+++ b/pkgs/by-name/or/orchard/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "orchard";
-  version = "0.56.1";
+  version = "0.58.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "orchard";
     rev = version;
-    hash = "sha256-axzEWud7hY321RkbaFtVKhSn7WFHeYOFHDdKRh25zaY=";
+    hash = "sha256-14trpwIFIZEqmRGz4d3FsfzCb21s77P4eVw90Civyro=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -25,7 +25,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-yFqYNfBHvUiBQ6OZlNq4aUBg48g8VnuIBYEAKKrb6Y4=";
+  vendorHash = "sha256-LjvLaegHmx1frWy+VzIkX9uH/sp/O2NS5dxjUD5Vihs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
