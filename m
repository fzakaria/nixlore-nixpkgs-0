From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperjam: 1.2.1 -> 1.2.2
Date: Mon, 11 Aug 2025 00:41:53 +0000
Message-ID: <432660.patch.70251d2c77ec@nixpkgs.nixlore.dev>
In-Reply-To: <432660@nixpkgs.nixlore.dev>
References: <432660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432660/commits/70251d2c77ec8c6c30d2206c60cf613a8c637f9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperjam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
index de735a8f1bc5..e6c9ea205897 100644
--- a/pkgs/by-name/pa/paperjam/package.nix
+++ b/pkgs/by-name/pa/paperjam/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "paperjam";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchurl {
     url = "https://mj.ucw.cz/download/linux/paperjam-${finalAttrs.version}.tar.gz";
-    hash = "sha256-vTjtNTkBHwfoRDshmFu1zZfGVuEtk2NXH5JdA5Ekg5s=";
+    hash = "sha256-ooGRLQCpNfSQziCHPoe4LVIDu2GAMmvhvsYBhKyrMPw=";
   };
 
   buildInputs = [
