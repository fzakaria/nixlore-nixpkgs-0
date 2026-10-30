From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python3Packages.oslo-metrics: 0.16.0 -> 0.17.0
Date: Fri, 30 Oct 2026 11:21:25 +0000
Message-ID: <580938.patch.b773549069b9@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/b773549069b9047f009a59708583548e5874510d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/oslo.metrics/compare/0.16.0...0.17.0
---
 pkgs/development/python-modules/oslo-metrics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-metrics/default.nix b/pkgs/development/python-modules/oslo-metrics/default.nix
index d2503d24cdd5..f9642fd8bb6c 100644
--- a/pkgs/development/python-modules/oslo-metrics/default.nix
+++ b/pkgs/development/python-modules/oslo-metrics/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oslo-metrics";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.metrics";
     tag = finalAttrs.version;
-    hash = "sha256-LV4NGHs0lBtktjzboOsPOnA56QqjnaKwtGGdy5WlW6Q=";
+    hash = "sha256-LleTAA66sMbvIFz8tZkjvKqfcecv4b710kVhbNOKx4Y=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
