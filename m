From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] soapui: swap license to eupl11
Date: Sat, 04 Oct 2025 14:57:57 +0000
Message-ID: <448555.patch.ca59f1536090@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/ca59f15360909094c811ac14d665b73fe1564a45
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soapui/package.nix b/pkgs/by-name/so/soapui/package.nix
index 1788c7e4b08b..31add3917376 100644
--- a/pkgs/by-name/so/soapui/package.nix
+++ b/pkgs/by-name/so/soapui/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     description = "Most Advanced REST & SOAP Testing Tool in the World";
     homepage = "https://www.soapui.org/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = "SoapUI End User License Agreement";
+    license = lib.licenses.eupl11;
     maintainers = with maintainers; [ gerschtli ];
     platforms = platforms.linux; # we don't fetch the dmg yet
     mainProgram = "soapui";
