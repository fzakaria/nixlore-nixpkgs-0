From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raylib: 6.0 -> 6.2
Date: Thu, 15 Oct 2026 18:49:20 +0000
Message-ID: <574555.patch.f9f3703e39bb@nixpkgs.nixlore.dev>
In-Reply-To: <574555@nixpkgs.nixlore.dev>
References: <574555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574555/commits/f9f3703e39bba3e7de9d291cb84b2c20ff26d8cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raylib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index e08181297cb8..c769c5281bb7 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -38,13 +38,13 @@ lib.checkListOfEnum "raylib: platform"
       __structuredAttrs = true;
 
       pname = "raylib";
-      version = "6.0";
+      version = "6.2";
 
       src = fetchFromGitHub {
         owner = "raysan5";
         repo = "raylib";
         rev = finalAttrs.version;
-        hash = "sha256-8+6MDTMc7Spix4ndAUzp51Q5iWcl7pQmyXuV2RutnOk=";
+        hash = "sha256-z885D8MdNdx/sOG+xMfk2gwZfaIrgMnbW7Xx1Ee4f6M=";
       };
 
       # autoPatchelfHook is needed for appendRunpaths
