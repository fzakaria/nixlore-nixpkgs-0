From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.json5: add changelog to meta
Date: Wed, 13 Aug 2025 20:38:16 +0000
Message-ID: <433485.patch.55e2601361a9@nixpkgs.nixlore.dev>
In-Reply-To: <433485@nixpkgs.nixlore.dev>
References: <433485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433485/commits/55e2601361a9bbe8d06808e7ce91f210c8f2e8b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json5/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/json5/default.nix b/pkgs/development/python-modules/json5/default.nix
index 9c5383c87eec..affea87f7b13 100644
--- a/pkgs/development/python-modules/json5/default.nix
+++ b/pkgs/development/python-modules/json5/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python implementation of the JSON5 data format";
     homepage = "https://github.com/dpranke/pyjson5";
+    changelog = "https://github.com/dpranke/pyjson5/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ veehaitch ];
     mainProgram = "pyjson5";
