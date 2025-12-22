From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bilibili-api-python: 17.4.0 -> 17.4.1
Date: Mon, 22 Dec 2025 11:32:24 +0000
Message-ID: <473254.patch.a57580bc2a6e@nixpkgs.nixlore.dev>
In-Reply-To: <473254@nixpkgs.nixlore.dev>
References: <473254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473254/commits/a57580bc2a6e66c3971dfa7f1b8851c6537e1050
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bilibili-api-python/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
index 15daa93fd125..e5560e774213 100644
--- a/pkgs/development/python-modules/bilibili-api-python/default.nix
+++ b/pkgs/development/python-modules/bilibili-api-python/default.nix
@@ -24,13 +24,13 @@
 
 buildPythonPackage rec {
   pname = "bilibili-api-python";
-  version = "17.4.0";
+  version = "17.4.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "bilibili_api_python";
     inherit version;
-    hash = "sha256-OWMQwYIP2TGkahDGEVIzviUOjbMVombupgjA9iXN8e8=";
+    hash = "sha256-Ww8WRoz7s+6AHH18yXD5CCJS9nWMbYxIxdjaxCI1y2I=";
   };
 
   # The upstream uses requirements.txt, which overly strict version constraints.
