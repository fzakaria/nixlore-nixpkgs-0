From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli-unwrapped: 2.31.1 -> 2.35.1
Date: Wed, 28 Oct 2026 06:04:31 +0000
Message-ID: <579939.patch.e7f541720d4d@nixpkgs.nixlore.dev>
In-Reply-To: <579939@nixpkgs.nixlore.dev>
References: <579939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579939/commits/e7f541720d4d08189bc9503852dbb5bab251fd51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro-cli-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
index c102bd3644c6..3e55ef19aa02 100644
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -17,7 +17,7 @@
 # That is handled by the kiro-cli package, which wraps this one in an FHS env.
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli-unwrapped";
-  version = "2.31.1";
+  version = "2.35.1";
 
   __structuredAttrs = true;
 
@@ -25,15 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-Iu70wZxCeCMWsOJM3TOZAkdg7skFa0KYdRy5nzN5Ws4=";
+        hash = "sha256-tOyPYcRm2/sGtzly+nRvT5a/Gavi1DB6882Yi951G1Y=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-zz/HaBzKlnfhjA0iNx/mDXkhynPqnXUdePnLRwwNzm0=";
+        hash = "sha256-kz1T7SY2xQNft3XnJfc5h4iOezmKC9sJpLXwNbfgv0A=";
       };
       aarch64-darwin = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/Kiro%20CLI.dmg";
-        hash = "sha256-BiziggHqDe00Ox9LvhQaDzOLoS3imNyjiAyxb3XTLpg=";
+        hash = "sha256-Zb0T3UsBO99S9wyvmw03BrxKbCPZ89awaSZU02Mq7+w=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
