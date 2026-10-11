From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.tokenspeed-triton: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:57 +0000
Message-ID: <572961.patch.1ff0e529672a@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/1ff0e529672ab5696a30d3ce695a2b2ef68fe956
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenspeed-triton/bin.nix     | 1 -
 pkgs/development/python-modules/tokenspeed-triton/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tokenspeed-triton/bin.nix b/pkgs/development/python-modules/tokenspeed-triton/bin.nix
index e08a754480d9..7b48c06eaa09 100644
--- a/pkgs/development/python-modules/tokenspeed-triton/bin.nix
+++ b/pkgs/development/python-modules/tokenspeed-triton/bin.nix
@@ -37,7 +37,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-triton";
   version = "3.8.10.post20260920";
   pyproject = false;
-  __structuredAttrs = true;
 
   src = fetchPypi {
     format = "wheel";
diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
index 90de9eda745c..f15d8c30db58 100644
--- a/pkgs/development/python-modules/tokenspeed-triton/default.nix
+++ b/pkgs/development/python-modules/tokenspeed-triton/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-triton";
   version = "3.8.10.post20260920";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lightseekorg";
