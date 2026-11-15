From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.copr: 2.7 -> 2.10
Date: Sun, 15 Nov 2026 09:54:11 +0000
Message-ID: <588527.patch.7737dd53f61c@nixpkgs.nixlore.dev>
In-Reply-To: <588527@nixpkgs.nixlore.dev>
References: <588527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588527/commits/7737dd53f61c323aad19977eee16688caa636234
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/copr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/copr/default.nix b/pkgs/development/python-modules/copr/default.nix
index ed8c02a48be4..61ead9f06a1b 100644
--- a/pkgs/development/python-modules/copr/default.nix
+++ b/pkgs/development/python-modules/copr/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "copr";
-  version = "2.7";
+  version = "2.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Q6qohAA0JcxFb19uZQsTicpqsSrqpvwJ5RChzKfB8SI=";
+    hash = "sha256-YLb6S9WGE2BPD6Dhk5aCRuEgpqen0Ii54UgQgahDz0Y=";
   };
 
   build-system = [ setuptools ];
