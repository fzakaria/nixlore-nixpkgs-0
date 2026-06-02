From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cftime: add changelog
Date: Tue, 02 Jun 2026 23:19:04 +0000
Message-ID: <527329.patch.a54e6a37a9d7@nixpkgs.nixlore.dev>
In-Reply-To: <527329@nixpkgs.nixlore.dev>
References: <527329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527329/commits/a54e6a37a9d754aa6c14ca3ffbba47611a419054
X-GitHub-Login: Sigmanificient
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
