From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloudflare: 5.9.0 -> 5.10.0
Date: Fri, 13 Nov 2026 11:08:55 +0000
Message-ID: <587611.patch.64b08a7acd7a@nixpkgs.nixlore.dev>
In-Reply-To: <587611@nixpkgs.nixlore.dev>
References: <587611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587611/commits/64b08a7acd7a99d971524eeb9e011cb4e759e596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudflare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index 6fd1ba5fa6e9..15ff20bdee06 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "cloudflare";
-  version = "5.9.0";
+  version = "5.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HJueJDYCx1TgNjYgQnJCLcRXdvO6vcZ/g0HKTVWdSeg=";
+    hash = "sha256-PhrI9x9QmNw1Qb/XeuDTq9cQrr70gJMCHn039rtYTKA=";
   };
 
   postPatch = ''
