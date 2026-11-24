From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riotx: 1.15.4 -> 2.0.0
Date: Tue, 24 Nov 2026 03:11:08 +0000
Message-ID: <592399.patch.bba4136a48d7@nixpkgs.nixlore.dev>
In-Reply-To: <592399@nixpkgs.nixlore.dev>
References: <592399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592399/commits/bba4136a48d7dcdb7377998eba4e829511b8a7b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riotx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
index fb666fc1cdd5..5ea00443b33c 100644
--- a/pkgs/by-name/ri/riotx/package.nix
+++ b/pkgs/by-name/ri/riotx/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "riotx";
-  version = "1.15.4";
+  version = "2.0.0";
 
   src = fetchzip {
     url = "https://github.com/redis/riotx-dist/releases/download/v${finalAttrs.version}/riotx-${finalAttrs.version}.zip";
-    hash = "sha256-heMA8tgW6QE2QSsT1lJkEfWTGLCj5Yr6xZg60egwxXQ=";
+    hash = "sha256-VYgfuVjGWuAC3F9U8L4YzytFoyof92gHnRrzdpq5L+0=";
   };
 
   nativeBuildInputs = [
