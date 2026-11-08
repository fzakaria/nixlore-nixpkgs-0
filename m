From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msprime: 1.4.4 -> 1.4.5
Date: Sun, 08 Nov 2026 19:56:01 +0000
Message-ID: <585076.patch.1b2737536e91@nixpkgs.nixlore.dev>
In-Reply-To: <585076@nixpkgs.nixlore.dev>
References: <585076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585076/commits/1b2737536e91ec0b6c9ea52ab525126eb70f86f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msprime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
index 797b8d6b50d3..294496cc8e42 100644
--- a/pkgs/development/python-modules/msprime/default.nix
+++ b/pkgs/development/python-modules/msprime/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "msprime";
-  version = "1.4.4";
+  version = "1.4.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VN62vj2A8tn6A7fwOYgwJM3r2xSFGokKEmUNetb+xWg=";
+    hash = "sha256-Cgb6MDZaaawniPXC67QLwL9OnsB9CksKbDD8OAgKp7w=";
   };
 
   postPatch = ''
