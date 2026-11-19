From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gower: 0.1.2 -> 0-unstable-2022-11-13
Date: Thu, 19 Nov 2026 13:43:19 +0000
Message-ID: <590470.patch.26a24d4780f0@nixpkgs.nixlore.dev>
In-Reply-To: <590470@nixpkgs.nixlore.dev>
References: <590470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590470/commits/26a24d4780f02f1fdb11453772dfbc38027dab67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gower/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
index af24a3cfe4a4..1733661908c0 100644
--- a/pkgs/development/python-modules/gower/default.nix
+++ b/pkgs/development/python-modules/gower/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage {
 
   pname = "gower";
-  version = "0.1.2";
+  version = "0-unstable-2022-11-13";
   pyproject = true;
 
   src = fetchFromGitHub {
