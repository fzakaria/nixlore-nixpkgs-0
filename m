From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.consolekit: add changelog to meta
Date: Sun, 28 Dec 2025 00:32:39 +0000
Message-ID: <474680.patch.f3b30d54364a@nixpkgs.nixlore.dev>
In-Reply-To: <474680@nixpkgs.nixlore.dev>
References: <474680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474680/commits/f3b30d54364a6ffccbc0f395d2b4eff2229f8afb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/consolekit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/consolekit/default.nix b/pkgs/development/python-modules/consolekit/default.nix
index 58a66d780c69..069603dc5fac 100644
--- a/pkgs/development/python-modules/consolekit/default.nix
+++ b/pkgs/development/python-modules/consolekit/default.nix
@@ -10,6 +10,7 @@
   mistletoe,
   typing-extensions,
 }:
+
 buildPythonPackage rec {
   pname = "consolekit";
   version = "1.11.0";
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   meta = {
     description = "Additional utilities for click";
     homepage = "https://github.com/domdfcoding/consolekit";
+    changelog = "https://github.com/domdfcoding/consolekit/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tyberius-prime ];
   };
