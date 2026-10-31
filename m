From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riotx: 1.15.1 -> 1.15.2
Date: Sat, 31 Oct 2026 02:45:05 +0000
Message-ID: <581240.patch.27ae4576bf15@nixpkgs.nixlore.dev>
In-Reply-To: <581240@nixpkgs.nixlore.dev>
References: <581240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581240/commits/27ae4576bf1575a164abb98fdd953bc514707d50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riotx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
index 2392ac6025da..905edc86e8b6 100644
--- a/pkgs/by-name/ri/riotx/package.nix
+++ b/pkgs/by-name/ri/riotx/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "riotx";
-  version = "1.15.1";
+  version = "1.15.2";
 
   src = fetchzip {
     url = "https://github.com/redis/riotx-dist/releases/download/v${finalAttrs.version}/riotx-${finalAttrs.version}.zip";
-    hash = "sha256-IotoZsbwttfrb2I4bqPf/MPzZOThNazovz9U7qJ2i7s=";
+    hash = "sha256-Ik7Dkx1EJCgxqzFkBZ1RsNhp3Yi4k+6RVM4Y0g+rc8c=";
   };
 
   nativeBuildInputs = [
