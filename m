From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: wire the right test
Date: Fri, 25 Sep 2026 20:36:47 +0000
Message-ID: <566952.patch.89bea80ddfd3@nixpkgs.nixlore.dev>
In-Reply-To: <566952@nixpkgs.nixlore.dev>
References: <566952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566952/commits/89bea80ddfd33ea444e1305592d987b3cd793546
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not nixosTests.grist-core, it's nixosTests.grist.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/gr/grist-core/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index 39f55b567324..dd37039ee313 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -216,7 +216,7 @@ stdenv.mkDerivation (
       inherit pythonEnv;
       enterpriseSrc = enterprise.src;
       enterpriseOfflineCache = enterprise.offlineCache;
-      tests.grist-core = nixosTests.grist-core;
+      tests.grist-core = nixosTests.grist;
 
       updateScript = nix-update-script {
         extraArgs = [
