From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.humanbound-firewall: 0.3.4 -> 0.3.5
Date: Sat, 28 Nov 2026 01:02:42 +0000
Message-ID: <594412.patch.e4223cdccd68@nixpkgs.nixlore.dev>
In-Reply-To: <594412@nixpkgs.nixlore.dev>
References: <594412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594412/commits/e4223cdccd682cb053386f065289af481b21eb2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/humanbound-firewall/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound-firewall/default.nix b/pkgs/development/python-modules/humanbound-firewall/default.nix
index 2f3842ac16d0..0ed3ac8e1f6d 100644
--- a/pkgs/development/python-modules/humanbound-firewall/default.nix
+++ b/pkgs/development/python-modules/humanbound-firewall/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound-firewall";
-  version = "0.3.4";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound-firewall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jSqHJA0zxygFNrKqd69DiWWsVMKrvWWT2hmUr0GXbtE=";
+    hash = "sha256-Ss2f2PZb4AFhvOdi/8+adTv1L52sCIPWiOo7NTLZWus=";
   };
 
   build-system = [ setuptools ];
