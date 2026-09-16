From: "Luc" <luc@lucemans.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 7.27.1 -> 7.27.2
Date: Wed, 16 Sep 2026 14:11:35 +0000
Message-ID: <563913.patch.3ffcd8048953@nixpkgs.nixlore.dev>
In-Reply-To: <563913@nixpkgs.nixlore.dev>
References: <563913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563913/commits/3ffcd804895363ed88051ff0733b59f5bd73d173
X-GitHub-Login: lucemans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 4322a0d654e4..975120e18f49 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "7.27.1";
+  version = "7.27.2";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rdPXqA0ySnqh/rlMlfcDLyAd6egbggWHrRQRnXeQPFM=";
+    hash = "sha256-Hq43N6wK8qhGmVOWaslDcPMCLFznzdgziLZq0Ver/AI=";
   };
 
   __structuredAttrs = true;
