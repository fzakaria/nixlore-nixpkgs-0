From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-system-tools: 1.4.0 -> 1.4.1
Date: Thu, 04 Dec 2025 02:37:17 +0000
Message-ID: <467698.patch.e99a52843e06@nixpkgs.nixlore.dev>
In-Reply-To: <467698@nixpkgs.nixlore.dev>
References: <467698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467698/commits/e99a52843e061b655c09f2b75176243e47e3d04d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-system-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
index f242fba017ff..a2190a639010 100644
--- a/pkgs/by-name/tt/tt-system-tools/package.nix
+++ b/pkgs/by-name/tt/tt-system-tools/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tt-system-tools";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-system-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZtEs1XRho/EJShAV6+8Db2wxCK2QQBuNp+TRqb+ZiM4=";
+    hash = "sha256-bJtDfOXwtIKQMu8B+5/UYLmwBv/KTtGEsxAUhF2w6OY=";
   };
 
   nativeBuildInputs = [
