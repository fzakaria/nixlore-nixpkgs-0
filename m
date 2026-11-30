From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-language-server: 0.20.1 -> 0.20.2
Date: Mon, 30 Nov 2026 16:04:56 +0000
Message-ID: <595639.patch.cc74e50c9e65@nixpkgs.nixlore.dev>
In-Reply-To: <595639@nixpkgs.nixlore.dev>
References: <595639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595639/commits/cc74e50c9e657787220d87da0f165da746268c7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
index 14d45cfc1ccd..8522dbde5ea5 100644
--- a/pkgs/by-name/do/docker-language-server/package.nix
+++ b/pkgs/by-name/do/docker-language-server/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-language-server";
-  version = "0.20.1";
+  version = "0.20.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "docker-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OSAySCTK2temrVxmkRnrl5YWVbmkp8DRlXFVxTzEW3Q=";
+    hash = "sha256-HemswOg/p6DJaZfIpu/hgjGmdhIS5+kj9aV9FSCezgY=";
   };
 
-  vendorHash = "sha256-ztA+/4l180UKTKrsqTyysDcD4oQSDgnBYUaiKDF6LvI=";
+  vendorHash = "sha256-eI0Yf4ulJUwV27GpEG5ajB6R8JWCa9b1EAt4bStYzAE=";
 
   nativeBuildInputs = [
     installShellFiles
