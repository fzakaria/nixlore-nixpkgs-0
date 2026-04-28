From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pycycling: update changelog link
Date: Tue, 28 Apr 2026 10:12:59 +0000
Message-ID: <514376.patch.39725b582977@nixpkgs.nixlore.dev>
In-Reply-To: <514376@nixpkgs.nixlore.dev>
References: <514376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514376/commits/39725b582977f8c491b4771aee67731deeababf6
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycycling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycycling/default.nix b/pkgs/development/python-modules/pycycling/default.nix
index 706975af95ea..027753f69a50 100644
--- a/pkgs/development/python-modules/pycycling/default.nix
+++ b/pkgs/development/python-modules/pycycling/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   meta = {
     description = "Package for interacting with Bluetooth Low Energy (BLE) compatible bike trainers, power meters, radars and heart rate monitors";
     homepage = "https://github.com/zacharyedwardbull/pycycling";
-    changelog = "https://github.com/zacharyedwardbull/pycycling/releases/tag/${version}";
+    changelog = "https://github.com/zacharyedwardbull/pycycling/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ viraptor ];
   };
