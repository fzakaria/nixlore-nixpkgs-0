From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.pktgen: 26.03.0 -> 26.11.0
Date: Sun, 29 Nov 2026 22:14:12 +0000
Message-ID: <595255.patch.03894f4db673@nixpkgs.nixlore.dev>
In-Reply-To: <595255@nixpkgs.nixlore.dev>
References: <595255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595255/commits/03894f4db6738fa18a88249a0d0ad0d7344b7742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pktgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
index 695a5778084e..c129b75e82e0 100644
--- a/pkgs/by-name/pk/pktgen/package.nix
+++ b/pkgs/by-name/pk/pktgen/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pktgen";
-  version = "26.03.0";
+  version = "26.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pktgen";
     repo = "Pktgen-DPDK";
     tag = "pktgen-${finalAttrs.version}";
-    hash = "sha256-GNBo0WsHevoge97gUgDdNygCHSA5fQ/73ibsTvDvVYI=";
+    hash = "sha256-SuNfxeAwyFritbQRPk6osKeXMXGVFA7zWp3q+UkU5eI=";
   };
 
   nativeBuildInputs = [
