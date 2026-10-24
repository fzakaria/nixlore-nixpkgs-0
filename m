From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.peblar: enable darwin support
Date: Sat, 24 Oct 2026 22:00:56 +0000
Message-ID: <578532.patch.84915defc387@nixpkgs.nixlore.dev>
In-Reply-To: <578532@nixpkgs.nixlore.dev>
References: <578532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578532/commits/84915defc387daffc26ff55807e98d34f587a80f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peblar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
index 7bc4e92ca9c9..f8efdf8e4569 100644
--- a/pkgs/development/python-modules/peblar/default.nix
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -71,6 +71,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "peblar" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python client for Peblar EV chargers";
     homepage = "https://github.com/frenck/python-peblar";
