From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.dom-toml: add pythonImportsCheck
Date: Sun, 04 Jan 2026 02:29:59 +0000
Message-ID: <476764.patch.057788eb36f0@nixpkgs.nixlore.dev>
In-Reply-To: <476764@nixpkgs.nixlore.dev>
References: <476764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476764/commits/057788eb36f0cb41ea82ff63652201760d5779d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dom-toml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
index fb58f3b2ca42..bf9be3167422 100644
--- a/pkgs/development/python-modules/dom-toml/default.nix
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     tomli
   ];
 
+  pythonImportsCheck = [ "dom_toml" ];
+
   meta = {
     description = "Dom's tools for Tom's Obvious, Minimal Language";
     homepage = "https://github.com/domdfcoding/dom_toml";
