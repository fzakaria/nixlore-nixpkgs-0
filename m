From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.lime: enable __structuredAttrs
Date: Thu, 11 Jun 2026 13:40:18 +0000
Message-ID: <530733.patch.f4ebcc196ffc@nixpkgs.nixlore.dev>
In-Reply-To: <530733@nixpkgs.nixlore.dev>
References: <530733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530733/commits/f4ebcc196ffc4486bf209a228eb7403ebcba99b2
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lime/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index 1983b51dc2a4..ebbed5c79a01 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.2.0.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-dpYOTwVf61Pom1AiODuvyHtj8lusYmWYSwozPRpX94E=";
