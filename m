From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolblex: 0.17 -> 0.18
Date: Tue, 17 Nov 2026 00:42:32 +0000
Message-ID: <589259.patch.e9484e6d3496@nixpkgs.nixlore.dev>
In-Reply-To: <589259@nixpkgs.nixlore.dev>
References: <589259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589259/commits/e9484e6d34966a744d6244ccb8b7dc5d1797e502
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolblex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toolblex/package.nix b/pkgs/by-name/to/toolblex/package.nix
index a948b7124e21..2f3b485fc162 100644
--- a/pkgs/by-name/to/toolblex/package.nix
+++ b/pkgs/by-name/to/toolblex/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toolblex";
-  version = "0.17";
+  version = "0.18";
 
   src = fetchFromGitHub {
     owner = "emericg";
     repo = "toolBLEx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bDRrUm/3ZHi+L8o+2XIUyPJh5KFcsgxLC6610qdSwCY=";
+    hash = "sha256-NPx7TrkQKu9Hb1rtZomkoyhpj2h0WNZdWuNAbjykY0c=";
   };
 
   nativeBuildInputs = [
