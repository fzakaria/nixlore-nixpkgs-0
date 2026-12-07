From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.humanbound-firewall: 0.3.5 -> 0.4.1
Date: Mon, 07 Dec 2026 23:10:35 +0000
Message-ID: <598997.patch.d4441fcd1926@nixpkgs.nixlore.dev>
In-Reply-To: <598997@nixpkgs.nixlore.dev>
References: <598997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598997/commits/d4441fcd1926dbe5b2e26a52c127f29cfa4cf381
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/humanbound-firewall/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound-firewall/default.nix b/pkgs/development/python-modules/humanbound-firewall/default.nix
index 0ed3ac8e1f6d..89c17cd0d7c6 100644
--- a/pkgs/development/python-modules/humanbound-firewall/default.nix
+++ b/pkgs/development/python-modules/humanbound-firewall/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound-firewall";
-  version = "0.3.5";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound-firewall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ss2f2PZb4AFhvOdi/8+adTv1L52sCIPWiOo7NTLZWus=";
+    hash = "sha256-5Ez10oHSETMOVLUBuDjW7lJKLQ6VMOuDcTeAmTEh8ks=";
   };
 
   build-system = [ setuptools ];
