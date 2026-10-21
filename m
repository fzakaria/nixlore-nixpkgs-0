From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: 4.6.0 -> 4.7.0
Date: Wed, 21 Oct 2026 14:26:56 +0000
Message-ID: <576864.patch.5b78a714295d@nixpkgs.nixlore.dev>
In-Reply-To: <576864@nixpkgs.nixlore.dev>
References: <576864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576864/commits/5b78a714295d188bb78200f9f1f61d3999b8413a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meraki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index 03f8a182d3f9..505f9ca6620a 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meraki";
-  version = "4.6.0";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meraki";
     repo = "dashboard-api-python";
     tag = finalAttrs.version;
-    hash = "sha256-bEzSrsZm0uNH0JMes+aNrsixCP3KhxcynOcYxLvI9HA=";
+    hash = "sha256-L8J92qy1h0oDArQdg4TLAYMjp6rT9Zi//fk+Ddsdeqg=";
   };
 
   build-system = [ hatchling ];
