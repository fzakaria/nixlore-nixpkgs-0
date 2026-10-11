From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.tokenspeed-mla: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:56 +0000
Message-ID: <572961.patch.e240eccdc402@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/e240eccdc4026c5132d3a368fc9caee8faf82e1e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenspeed-mla/bin.nix     | 1 -
 pkgs/development/python-modules/tokenspeed-mla/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tokenspeed-mla/bin.nix b/pkgs/development/python-modules/tokenspeed-mla/bin.nix
index d995e52b5d3c..44e2ee7a4bc5 100644
--- a/pkgs/development/python-modules/tokenspeed-mla/bin.nix
+++ b/pkgs/development/python-modules/tokenspeed-mla/bin.nix
@@ -13,7 +13,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-mla";
   version = "0.2.10";
   format = "wheel";
-  __structuredAttrs = true;
 
   src = fetchPypi {
     format = "wheel";
diff --git a/pkgs/development/python-modules/tokenspeed-mla/default.nix b/pkgs/development/python-modules/tokenspeed-mla/default.nix
index d22127a0da2d..6efd76f3ec12 100644
--- a/pkgs/development/python-modules/tokenspeed-mla/default.nix
+++ b/pkgs/development/python-modules/tokenspeed-mla/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-mla";
   version = "0.2.10";
   pyproject = true;
-  __structuredAttrs = true;
 
   # No git tags. Using the commits named 'Update tokenspeed-mla to XXX'
   src = fetchFromGitHub {
