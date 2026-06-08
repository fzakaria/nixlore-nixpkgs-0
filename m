From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: 5.10 -> 5.10.1
Date: Mon, 08 Jun 2026 17:41:24 +0000
Message-ID: <529605.patch.e4ee25311f42@nixpkgs.nixlore.dev>
In-Reply-To: <529605@nixpkgs.nixlore.dev>
References: <529605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529605/commits/e4ee25311f425f5704ef5a06f0dcd21ddcc38c9f
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index 83f62f87bbe9..de3635b82153 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -13,10 +13,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "homebank";
-  version = "5.10";
+  version = "5.10.1";
   src = fetchurl {
     url = "https://www.gethomebank.org/public/sources/homebank-${finalAttrs.version}.tar.gz";
-    hash = "sha256-eD/Yuy67oJcT5dfBg9RU9KQ5PoKK9XY/dotIr6vFQ4Y=";
+    hash = "sha256-Z1EtMYjqRfkqb5Mm6CnBQq9a1QkwZwLzsEV6GrYR1Co=";
   };
 
   nativeBuildInputs = [
