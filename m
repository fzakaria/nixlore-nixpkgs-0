From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapv: 1.1.2.0 -> 1.1.3.0
Date: Thu, 22 Oct 2026 16:37:53 +0000
Message-ID: <577446.patch.b2cf0beac89c@nixpkgs.nixlore.dev>
In-Reply-To: <577446@nixpkgs.nixlore.dev>
References: <577446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577446/commits/b2cf0beac89c84772076f6ac1806da5cb59abbc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
index b9147f8ba2e6..8767f624fdfe 100644
--- a/pkgs/by-name/op/openapv/package.nix
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openapv";
-  version = "1.1.2.0";
+  version = "1.1.3.0";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openapv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zDz/JQrgsKT8bfRp3tWdaTurpilUsCZwFjFdA7k4PY8=";
+    hash = "sha256-tdzycn6iEowtTQvqgIJnlFWfd7pxwibB4we76UEgh3M=";
   };
 
   postPatch = ''
