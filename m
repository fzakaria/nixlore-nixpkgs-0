From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeronoi: 0.2.2 -> 0.4.0
Date: Sat, 25 Apr 2026 03:14:16 +0000
Message-ID: <513254.patch.5a8ed495542e@nixpkgs.nixlore.dev>
In-Reply-To: <513254@nixpkgs.nixlore.dev>
References: <513254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513254/commits/5a8ed495542ea8481cf4706b8ec164718939cd77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valeronoi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valeronoi/package.nix b/pkgs/by-name/va/valeronoi/package.nix
index 1e6295b08e30..4655bbdf643b 100644
--- a/pkgs/by-name/va/valeronoi/package.nix
+++ b/pkgs/by-name/va/valeronoi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valeronoi";
-  version = "0.2.2";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ccoors";
     repo = "valeronoi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5KXVSIqWDkXnpO+qgBzFtbJb444RW8dIVXp8Y/aAOrk=";
+    hash = "sha256-GUI3H4Gw8Ynzu/drfZPSiqNYDu86WRWHgrSCJgMrhVU=";
   };
 
   buildInputs = [
