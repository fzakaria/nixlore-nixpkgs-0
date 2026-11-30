From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] utf8cpp: enable structuredAttrs
Date: Mon, 30 Nov 2026 07:34:18 +0000
Message-ID: <595443.patch.859106aa1aaa@nixpkgs.nixlore.dev>
In-Reply-To: <595443@nixpkgs.nixlore.dev>
References: <595443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595443/commits/859106aa1aaa4159c2a1ef9c210df15dfe500d66
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index 0a1d6a726e5d..678ab88c92c5 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   meta = {
     homepage = "https://github.com/nemtrif/utfcpp";
