From: "Curtis Jones" <mail@curtisjones.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: 10.2.105 -> 10.4.57
Date: Fri, 05 Jun 2026 18:26:40 +0000
Message-ID: <528527.patch.7c3a8dd33c37@nixpkgs.nixlore.dev>
In-Reply-To: <528527@nixpkgs.nixlore.dev>
References: <528527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528527/commits/7c3a8dd33c370035da094945f29af7641cd5abe5
X-GitHub-Login: ikubetoomuzik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index 8009886e0a45..f1d26cb4ce44 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -10,12 +10,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unifi-controller";
-  version = "10.2.105";
+  version = "10.4.57";
 
   # see https://community.ui.com/releases / https://www.ui.com/download/unifi
   src = fetchurl {
     url = "https://dl.ui.com/unifi/${finalAttrs.version}/unifi_sysvinit_all.deb";
-    hash = "sha256-MBTFxNwrIbx6UKZYCcZ+BjYjSlfdxL60Ogei/ba4O+U=";
+    hash = "sha256-/DeM+M0r7D0zS/e3Lqv80YYeX65nucFnNUcRMhBbIHI=";
   };
 
   nativeBuildInputs = [
