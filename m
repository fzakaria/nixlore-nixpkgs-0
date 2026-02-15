From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.pyvo: aadd changelog to meta
Date: Sun, 15 Feb 2026 03:30:23 +0000
Message-ID: <490560.patch.d1facae9eb79@nixpkgs.nixlore.dev>
In-Reply-To: <490560@nixpkgs.nixlore.dev>
References: <490560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490560/commits/d1facae9eb79fecdf8b91e7cea14fdc9da6e397c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyvo/default.nix b/pkgs/development/python-modules/pyvo/default.nix
index a2c53dde82a3..49767d311ea0 100644
--- a/pkgs/development/python-modules/pyvo/default.nix
+++ b/pkgs/development/python-modules/pyvo/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage rec {
   meta = {
     description = "Astropy affiliated package for accessing Virtual Observatory data and services";
     homepage = "https://github.com/astropy/pyvo";
+    changelog = "https://github.com/astropy/pyvo/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ smaret ];
   };
