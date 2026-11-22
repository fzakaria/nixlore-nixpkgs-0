From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aioquic: 1.3.0 -> 1.9.0
Date: Sun, 22 Nov 2026 08:01:33 +0000
Message-ID: <591631.patch.4b6edcd54d8a@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/4b6edcd54d8a0cc90b04acea7a87a559aaf498a3
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aiortc/aioquic/blob/1.9.0/docs/changelog.rst
---
 pkgs/development/python-modules/aioquic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index ce7d3959d24c..f268599c29db 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioquic";
-  version = "1.3.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KNBwshg+PnmvqdTnvVWJYNDVOuuYvAzwo1iyebp5fJI=";
+    hash = "sha256-3aqSqYN4sqOQn/xhzWLDnexpDn95k0X+AGFswONuX38=";
   };
 
   build-system = [ setuptools ];
