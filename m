From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad-gooey: fix version
Date: Wed, 29 Jul 2026 01:40:10 +0000
Message-ID: <546911.patch.34ba22963418@nixpkgs.nixlore.dev>
In-Reply-To: <546911@nixpkgs.nixlore.dev>
References: <546911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546911/commits/34ba22963418860d03ab6126710bf0866a383e5c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-gooey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index df045bd99945..b28858c30371 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage {
   pname = "datalad-gooey";
   # many bug fixes on `master` but no new release
-  version = "unstable-2024-02-20";
+  version = "0.2.0-unstable-2024-02-20";
   pyproject = true;
 
   src = fetchFromGitHub {
