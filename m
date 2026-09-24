From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interactsh: 1.3.1 -> 1.4.1
Date: Thu, 24 Sep 2026 14:25:58 +0000
Message-ID: <566526.patch.0a00befb0761@nixpkgs.nixlore.dev>
In-Reply-To: <566526@nixpkgs.nixlore.dev>
References: <566526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566526/commits/0a00befb0761a94d272613fe0118de737c145b58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/interactsh/package.nix b/pkgs/by-name/in/interactsh/package.nix
index 39e46b46d455..258e23640547 100644
--- a/pkgs/by-name/in/interactsh/package.nix
+++ b/pkgs/by-name/in/interactsh/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "interactsh";
-  version = "1.3.1";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "interactsh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kso++52oYvfs5LC65iS7gIxNKN7+XbAHrs0KP8cUH7g=";
+    hash = "sha256-26EE10Cox/+Nof0+is4UzE7oaHCb3+9wiNWitAHjnCA=";
   };
 
-  vendorHash = "sha256-BS6Wg5w+csmzqO4iQ/W5caQz9YQLZgEJcKBaqnaVNqs=";
+  vendorHash = "sha256-QwsA04XqjZBrTKoiSI+AJWo0bS6L2WJoD93SMgpOpMU=";
 
   modRoot = ".";
   subPackages = [
