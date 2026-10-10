From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dippi: 5.0.2 -> 5.0.3
Date: Sat, 10 Oct 2026 07:05:17 +0000
Message-ID: <572368.patch.f55ce842bfbe@nixpkgs.nixlore.dev>
In-Reply-To: <572368@nixpkgs.nixlore.dev>
References: <572368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572368/commits/f55ce842bfbee2d20f49bbd830ff7728f98a36ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dippi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dippi/package.nix b/pkgs/by-name/di/dippi/package.nix
index 138dfe7ffc7a..7269c1add45e 100644
--- a/pkgs/by-name/di/dippi/package.nix
+++ b/pkgs/by-name/di/dippi/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dippi";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchFromGitHub {
     owner = "cassidyjames";
     repo = "dippi";
     rev = finalAttrs.version;
-    hash = "sha256-PfJp4DOM4uaDaKMYeLS70LA00mCeW/jaLmduJ1Wej4k=";
+    hash = "sha256-8xtSTOMIBKi9vkBSjux9jh0ugmo+7UvTZYl1RpBgRDc=";
   };
 
   nativeBuildInputs = [
