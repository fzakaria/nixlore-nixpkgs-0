From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-04-20 -> 1.1-unstable-2026-04-30
Date: Sun, 03 May 2026 20:38:38 +0000
Message-ID: <516222.patch.0bbe8b41cd1f@nixpkgs.nixlore.dev>
In-Reply-To: <516222@nixpkgs.nixlore.dev>
References: <516222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516222/commits/0bbe8b41cd1ff15d03df7347e87b05c086600f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 2f6c5eaf39f8..97450c5b3626 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-04-20";
+  version = "1.1-unstable-2026-04-30";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "42e09ba54980b64c59991e446b5384484f5619a3";
-    hash = "sha256-sHRVDrPsBOrAsQhuLzocKzAwbaloo4YSQjIZF22O+Ww=";
+    rev = "a4d41faae34da170a19aad859e748af0aafa2e6d";
+    hash = "sha256-dqtjgOMwDp90p4HytNYDTvCIWr2vrPWNqZBX3M9Wc4o=";
   };
 
   nativeBuildInputs = [
