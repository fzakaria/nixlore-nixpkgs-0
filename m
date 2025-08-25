From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.motmetrics: 1.4.0-unstable-2025-01-14 -> 1.4.0
Date: Mon, 25 Aug 2025 02:59:21 +0000
Message-ID: <436653.patch.d1943bbb4c76@nixpkgs.nixlore.dev>
In-Reply-To: <436653@nixpkgs.nixlore.dev>
References: <436653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436653/commits/d1943bbb4c76e7fc034ffc874cad00a5e411b690
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/motmetrics/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/motmetrics/default.nix b/pkgs/development/python-modules/motmetrics/default.nix
index b29ed9b00602..dab877729751 100644
--- a/pkgs/development/python-modules/motmetrics/default.nix
+++ b/pkgs/development/python-modules/motmetrics/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage {
   pname = "motmetrics";
-  version = "1.4.0-unstable-2025-01-14";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
