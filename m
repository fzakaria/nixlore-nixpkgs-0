From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-markdown: 3.11.3.20261108 -> 3.11.4.20261206
Date: Sat, 28 Nov 2026 00:32:20 +0000
Message-ID: <594403.patch.c033ada666e0@nixpkgs.nixlore.dev>
In-Reply-To: <594403@nixpkgs.nixlore.dev>
References: <594403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594403/commits/c033ada666e047ae6b37ff9303d37c0086f165d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-markdown/default.nix b/pkgs/development/python-modules/types-markdown/default.nix
index e7a6b8307cc1..46806355cc04 100644
--- a/pkgs/development/python-modules/types-markdown/default.nix
+++ b/pkgs/development/python-modules/types-markdown/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-markdown";
-  version = "3.11.3.20261108";
+  version = "3.11.4.20261206";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_markdown";
     inherit (finalAttrs) version;
-    hash = "sha256-6sAYj8jay/m7vqaKCu6Yx9OwAI+LHe8aFBzWad18cIo=";
+    hash = "sha256-vMSVKWJYc2/Gat47VcwXkauCNNPegnJSTCUoFHIsUrw=";
   };
 
   build-system = [ setuptools ];
