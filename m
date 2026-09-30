From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyweatherflowudp: enable darwin support
Date: Wed, 30 Sep 2026 10:48:08 +0000
Message-ID: <568580.patch.27389bf4b552@nixpkgs.nixlore.dev>
In-Reply-To: <568580@nixpkgs.nixlore.dev>
References: <568580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568580/commits/27389bf4b552fa57442063e02514b2327c8cdfd8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyweatherflowudp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyweatherflowudp/default.nix b/pkgs/development/python-modules/pyweatherflowudp/default.nix
index c6b2313bbc7c..19e840019d13 100644
--- a/pkgs/development/python-modules/pyweatherflowudp/default.nix
+++ b/pkgs/development/python-modules/pyweatherflowudp/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage (finalAttrs: {
     "test_invalid_messages"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Library to receive UDP Packets from Weatherflow Weatherstations";
     homepage = "https://github.com/briis/pyweatherflowudp";
