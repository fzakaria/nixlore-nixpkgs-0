From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.patiencediff: 0.2.19 -> 1.0.2
Date: Tue, 20 Oct 2026 05:21:15 +0000
Message-ID: <576244.patch.3259e35c11ac@nixpkgs.nixlore.dev>
In-Reply-To: <576244@nixpkgs.nixlore.dev>
References: <576244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576244/commits/3259e35c11ac75c4c3c976b954d34111d1341e54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patiencediff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/patiencediff/default.nix b/pkgs/development/python-modules/patiencediff/default.nix
index 9cc8baae03c5..e40e97da0b74 100644
--- a/pkgs/development/python-modules/patiencediff/default.nix
+++ b/pkgs/development/python-modules/patiencediff/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "patiencediff";
-  version = "0.2.19";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "breezy-team";
     repo = "patiencediff";
     tag = "v${version}";
-    hash = "sha256-xynrYf5oCIPk22jqjvXNYTyaXzVaUjRpn35vbx+t8vU=";
+    hash = "sha256-A4iVdUa5K4wiq7MZp5LAqgKhJ3umkAZB8+eBM8URxCk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-JW2Oj1oxAVf9K3lyJQpbHqw9eeNYDg3Agb189bduqlI=";
+    hash = "sha256-OU7LD1LhHpHuxssVa/LDVm3/5mGQkkv1SQopeQLjRtQ=";
   };
 
   # make rust bindings non-optional
