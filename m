From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asynch: 0.4.0 -> 0.4.1
Date: Thu, 10 Dec 2026 17:49:05 +0000
Message-ID: <600441.patch.cb34fd67ac37@nixpkgs.nixlore.dev>
In-Reply-To: <600441@nixpkgs.nixlore.dev>
References: <600441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600441/commits/cb34fd67ac37387599e83a06cd8cba01ee57a454
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174905.XJdpmUEm9J3infbGlPrOMhmjPIzSsV_arkRMTAfOAHs@z>

---
 pkgs/development/python-modules/asynch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
index c32a3e468444..741447fe3ec2 100644
--- a/pkgs/development/python-modules/asynch/default.nix
+++ b/pkgs/development/python-modules/asynch/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asynch";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "long2ice";
     repo = "asynch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iLhhk7EiNHMVzxlw7HWjS00GwZ8cRXPz3jih1edWde4=";
+    hash = "sha256-WY3pmgZU5FmdUYgCKX21d2faa8cyBY2ZntNBkuhTjIY=";
   };
 
   disabled = pythonOlder "3.11";
