From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.cftime: add changelog
Date: Wed, 19 Aug 2026 10:13:34 +0000
Message-ID: <554240.patch.4db63a35b5ac@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/4db63a35b5ac4cfa4fe63fef559b42f35ab9ca3c
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cftime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cftime/default.nix b/pkgs/development/python-modules/cftime/default.nix
index e1caedc63d68..f232f5748e08 100644
--- a/pkgs/development/python-modules/cftime/default.nix
+++ b/pkgs/development/python-modules/cftime/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Time-handling functionality from netcdf4-python";
+    changelog = "https://github.com/Unidata/cftime/blob/v${finalAttrs.version}rel/Changelog";
     homepage = "https://github.com/Unidata/cftime";
     license = lib.licenses.mit;
     maintainers = [ ];
