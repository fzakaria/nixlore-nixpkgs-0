From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.govee-led-wez: 0.0.15 -> 0.0.6
Date: Thu, 28 Aug 2025 10:09:45 +0000
Message-ID: <437866.patch.2db711966ed4@nixpkgs.nixlore.dev>
In-Reply-To: <437866@nixpkgs.nixlore.dev>
References: <437866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437866/commits/2db711966ed402dee90d456607df9a743ce0526c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/govee-led-wez/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/govee-led-wez/default.nix b/pkgs/development/python-modules/govee-led-wez/default.nix
index 25b60113a8da..e6f9d0ce382a 100644
--- a/pkgs/development/python-modules/govee-led-wez/default.nix
+++ b/pkgs/development/python-modules/govee-led-wez/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage {
   pname = "govee-led-wez";
-  version = "0.0.15";
+  version = "0.0.6";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
