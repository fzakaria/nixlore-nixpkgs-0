From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: 4.5.0 -> 4.6.0
Date: Sat, 10 Oct 2026 09:47:21 +0000
Message-ID: <572433.patch.4c9705f92757@nixpkgs.nixlore.dev>
In-Reply-To: <572433@nixpkgs.nixlore.dev>
References: <572433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572433/commits/4c9705f92757ead1a82e003b1b00b00f0527a580
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meraki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index f64fc03e4b19..03f8a182d3f9 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meraki";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meraki";
     repo = "dashboard-api-python";
     tag = finalAttrs.version;
-    hash = "sha256-SYILd5epeB/V/fa+yxZvT49eHapZnqxcTW1s8gH3fAY=";
+    hash = "sha256-bEzSrsZm0uNH0JMes+aNrsixCP3KhxcynOcYxLvI9HA=";
   };
 
   build-system = [ hatchling ];
