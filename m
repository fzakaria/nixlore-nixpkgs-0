From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.demjson3: enable __structuredAttrs
Date: Wed, 10 Jun 2026 13:31:35 +0000
Message-ID: <530366.patch.45515764f3b0@nixpkgs.nixlore.dev>
In-Reply-To: <530366@nixpkgs.nixlore.dev>
References: <530366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530366/commits/45515764f3b0ba54ad4e0b2b2b7a1e037b8d7fe3
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/demjson3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/demjson3/default.nix b/pkgs/development/python-modules/demjson3/default.nix
index 6171bc3281c8..d365f9e95a2c 100644
--- a/pkgs/development/python-modules/demjson3/default.nix
+++ b/pkgs/development/python-modules/demjson3/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   version = "3.0.6";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-N8g7DG6wjSXe/IjfCipIddWKeAmpZQvW7uev2AU826w=";
