From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-translations: 6.6.2 -> 6.8.2
Date: Wed, 28 Oct 2026 00:59:53 +0000
Message-ID: <579874.patch.3f974d3d3f4f@nixpkgs.nixlore.dev>
In-Reply-To: <579874@nixpkgs.nixlore.dev>
References: <579874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579874/commits/3f974d3d3f4f2abe21c3cdb27305a394507c4786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-translations/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-translations/package.nix b/pkgs/by-name/ci/cinnamon-translations/package.nix
index 5d77a779ec66..08aa87b68d74 100644
--- a/pkgs/by-name/ci/cinnamon-translations/package.nix
+++ b/pkgs/by-name/ci/cinnamon-translations/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-translations";
-  version = "6.6.2";
+  version = "6.8.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-translations";
     tag = finalAttrs.version;
-    hash = "sha256-DHwW9YrQFNtTvY4/QMBVLQ2idyuknacZvoMIMiHFsU4=";
+    hash = "sha256-i5e3OddOUrsvuSlLO4BSLjvQ4v95lfzb0Ncnmfzd7Cw=";
   };
 
   nativeBuildInputs = [
