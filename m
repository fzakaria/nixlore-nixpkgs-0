From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-sh: 3.1.7 -> 3.1.8
Date: Thu, 10 Dec 2026 04:32:09 +0000
Message-ID: <600152.patch.40f2c03e1697@nixpkgs.nixlore.dev>
In-Reply-To: <600152@nixpkgs.nixlore.dev>
References: <600152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600152/commits/40f2c03e169737f73a2277cafd34665f9e35774b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acme-sh/package.nix b/pkgs/by-name/ac/acme-sh/package.nix
index 9cd1657bd6dc..2fee7cad0ba9 100644
--- a/pkgs/by-name/ac/acme-sh/package.nix
+++ b/pkgs/by-name/ac/acme-sh/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "acme.sh";
-  version = "3.1.7";
+  version = "3.1.8";
 
   src = fetchFromGitHub {
     owner = "acmesh-official";
     repo = "acme.sh";
     tag = finalAttrs.version;
-    hash = "sha256-7ipUGuq45M1hnIH70XfjrxvPngFbAn93iSxlWB5Ggds=";
+    hash = "sha256-13alEsQyPY3a36Z2S2bbjxYFA+x4d3wWZ620e+20ezo=";
   };
 
   nativeBuildInputs = [
