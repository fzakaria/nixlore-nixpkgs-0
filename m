From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.jax-cuda12-pjrt: add GaetanLepage to maintainers
Date: Fri, 04 Sep 2026 20:46:11 +0000
Message-ID: <560004.patch.b0a5dc75b1cb@nixpkgs.nixlore.dev>
In-Reply-To: <560004@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004/commits/b0a5dc75b1cb71265a73e1ef40eb6b435f8eb5e3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax-cuda12-pjrt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
index a81b7fb6573b..c859c0a7f739 100644
--- a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
@@ -103,7 +103,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/jax-ml/jax/tree/main/jax_plugins/cuda";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      natsukium
+    ];
     platforms = lib.attrNames platforms;
     problems =
       lib.optionalAttrs (cudaPackages.cudaMajorVersion != "12") {
