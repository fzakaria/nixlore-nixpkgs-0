From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/51] rofi-file-browser: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:51 +0000
Message-ID: <488870.patch.13b282a42f44@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/13b282a42f446f2bc1cfd863f20013728bb471b8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-file-browser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
index e44272831c91..b33dad6bc837 100644
--- a/pkgs/by-name/ro/rofi-file-browser/package.nix
+++ b/pkgs/by-name/ro/rofi-file-browser/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
   ];
 
-  ROFI_PLUGINS_DIR = "$out/lib/rofi";
+  env.ROFI_PLUGINS_DIR = "$out/lib/rofi";
 
   dontUseCmakeBuildDir = true;
 
