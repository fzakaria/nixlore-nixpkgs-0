From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.autoflake: add changelog to meta
Date: Sat, 24 Oct 2026 08:56:31 +0000
Message-ID: <578214.patch.57c857bcfe8e@nixpkgs.nixlore.dev>
In-Reply-To: <578214@nixpkgs.nixlore.dev>
References: <578214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578214/commits/57c857bcfe8ef7f8027c751ae94759389bd70d40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autoflake/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index 1d0d1c4a2e8d..4bfea654940f 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Tool to remove unused imports and unused variables";
     homepage = "https://github.com/myint/autoflake";
+    changelog = "https://github.com/PyCQA/autoflake/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yuriaisaka ];
     mainProgram = "autoflake";
