From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zesarux: 12.1 -> 13.0
Date: Thu, 11 Jun 2026 12:52:32 +0000
Message-ID: <530721.patch.9ef07b4bb32b@nixpkgs.nixlore.dev>
In-Reply-To: <530721@nixpkgs.nixlore.dev>
References: <530721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530721/commits/9ef07b4bb32b38fc8e6711fc57f10284a1209da2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zesarux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zesarux/package.nix b/pkgs/by-name/ze/zesarux/package.nix
index 6e6a5ae89837..0614cb4a6636 100644
--- a/pkgs/by-name/ze/zesarux/package.nix
+++ b/pkgs/by-name/ze/zesarux/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zesarux";
-  version = "12.1";
+  version = "13.0";
 
   src = fetchFromGitHub {
     owner = "chernandezba";
     repo = "zesarux";
     tag = "ZEsarUX-${finalAttrs.version}";
-    hash = "sha256-899+n55+Sa+TqnQBH/kyhEIcIr/4pGZ3ekWgXb9NVOo=";
+    hash = "sha256-clwYn43Xswdo11T+aX78K1Qat5BoGwH3ByCT4qaMl8A=";
   };
 
   nativeBuildInputs = [
