From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.21 -> 3.3.22
Date: Mon, 30 Nov 2026 20:32:39 +0000
Message-ID: <595782.patch.11210c455038@nixpkgs.nixlore.dev>
In-Reply-To: <595782@nixpkgs.nixlore.dev>
References: <595782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595782/commits/11210c455038cde7ca54e728bff96e126465fe09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index 21918463b969..be423575cee5 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.21";
+  version = "3.3.22";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J9GMOpe9trtx9vpKrPpKk/a7MlTEcjBUvRnvzYkNTsI=";
+    hash = "sha256-plvVOc/9JYQAsb3c2ReId8AZRQ3DWSZ0/Bh+qzV9xsk=";
   };
 
   patches = [
