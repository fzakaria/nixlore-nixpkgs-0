From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmpppy: 0.7.2 -> 0.7.3
Date: Wed, 11 Feb 2026 21:18:53 +0000
Message-ID: <489539.patch.7a2450383c0f@nixpkgs.nixlore.dev>
In-Reply-To: <489539@nixpkgs.nixlore.dev>
References: <489539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489539/commits/7a2450383c0f845cafb4e4071922d3a6998d6fb4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmpppy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xmpppy/default.nix b/pkgs/development/python-modules/xmpppy/default.nix
index dc66ff0948f6..6a8ff89b9071 100644
--- a/pkgs/development/python-modules/xmpppy/default.nix
+++ b/pkgs/development/python-modules/xmpppy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "xmpppy";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xmpppy";
     repo = "xmpppy";
     tag = version;
-    hash = "sha256-lemHFPb1oQGL3O5lHOBsyEqTAzKmZ0khBHL73gXh8PA=";
+    hash = "sha256-DsASZi5eCm52gN9K59NA6Nmrwyue6ONYk/bF8khCoDs=";
   };
 
   dependencies = [ six ];
