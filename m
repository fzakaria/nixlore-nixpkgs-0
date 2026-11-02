From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opn2bankeditor: 1.3-unstable-2026-10-11 -> 1.3-unstable-2026-10-22
Date: Mon, 02 Nov 2026 08:17:23 +0000
Message-ID: <582133.patch.1ca93d1ebc81@nixpkgs.nixlore.dev>
In-Reply-To: <582133@nixpkgs.nixlore.dev>
References: <582133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582133/commits/1ca93d1ebc810a82cf22944c3bef8eec9f098777
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opn2bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index f46935c8b709..e1995dfcbd7e 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opn2bankeditor";
-  version = "1.3-unstable-2026-10-11";
+  version = "1.3-unstable-2026-10-22";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opn2bankeditor";
-    rev = "0236eb898830dcbc5bdf375f83e3ec3ba9f1d088";
+    rev = "f0c649c86b91317929def0c2a2b2d4e150bf4bd6";
     fetchSubmodules = true;
-    hash = "sha256-2FuFgmi+zG1Ayu6Z/CuNvdIcU8PQOThN9pRgxRz/egY=";
+    hash = "sha256-bj9iIUa5sh+AhIk3VvDbgx6BVQQNYQJfMorOvAvFUus=";
   };
 
   nativeBuildInputs = [
