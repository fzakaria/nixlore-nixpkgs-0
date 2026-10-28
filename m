From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.setupmeta: add changelog to meta
Date: Wed, 28 Oct 2026 06:41:46 +0000
Message-ID: <579944.patch.d665beff7208@nixpkgs.nixlore.dev>
In-Reply-To: <579944@nixpkgs.nixlore.dev>
References: <579944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579944/commits/d665beff72083c0ad79d724e644d36be8d2fc835
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setupmeta/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index 06f7d65ed9a0..0ee0c82f8a6d 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -63,6 +63,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python module to simplify setup.py files";
     homepage = "https://github.com/codrsquad/setupmeta";
+    changelog = "https://github.com/codrsquad/setupmeta/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
