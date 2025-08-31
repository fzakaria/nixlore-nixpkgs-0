From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mcp-server: 0.5.4 -> 0.5.6
Date: Sun, 31 Aug 2025 13:25:00 +0000
Message-ID: <438902.patch.ad96bca70742@nixpkgs.nixlore.dev>
In-Reply-To: <438902@nixpkgs.nixlore.dev>
References: <438902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438902/commits/ad96bca707427014d3203c4c5f1ddfd6fdab5b3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mcp-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
index 225473cd7d23..f1e6394629f4 100644
--- a/pkgs/development/python-modules/django-mcp-server/default.nix
+++ b/pkgs/development/python-modules/django-mcp-server/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-mcp-server";
-  version = "0.5.4";
+  version = "0.5.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omarbenhamid";
     repo = "django-mcp-server";
     tag = "v${version}";
-    hash = "sha256-MaJq+NCfYuNyvDhz5oZ3po5+XkJeE1qSOwcaqJfJl+o=";
+    hash = "sha256-HR4AzeDT/oWJe/exsV5AqwSebJPGT/vlzuk3qTgVb/M=";
   };
 
   build-system = [ poetry-core ];
