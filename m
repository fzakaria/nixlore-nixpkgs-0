From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] angband: 4.2.5 -> 4.2.6
Date: Sat, 03 Jan 2026 11:12:45 +0000
Message-ID: <476555.patch.5f1e182adabf@nixpkgs.nixlore.dev>
In-Reply-To: <476555@nixpkgs.nixlore.dev>
References: <476555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476555/commits/5f1e182adabf66b4638c0255c0548e0ad1256b92
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angband/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/angband/package.nix b/pkgs/by-name/an/angband/package.nix
index d11d8f523ca3..11e9bf5bb803 100644
--- a/pkgs/by-name/an/angband/package.nix
+++ b/pkgs/by-name/an/angband/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "angband";
-  version = "4.2.5";
+  version = "4.2.6";
 
   src = fetchFromGitHub {
     owner = "angband";
     repo = "angband";
-    rev = finalAttrs.version;
-    hash = "sha256-XH2FUTJJaH5TqV2UD1CKKAXE4CRAb6zfg1UQ79a15k0=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-lx2EfE3ylcH1vLAHwNT1me1l4e4Jspkw4YJIAOlu/0E=";
   };
 
   passthru.updateScript = nix-update-script { };
