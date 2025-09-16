From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prompt-toolkit: 3.0.51 -> 3.0.52
Date: Tue, 16 Sep 2025 23:40:12 +0000
Message-ID: <443601.patch.48d7ac0d04e8@nixpkgs.nixlore.dev>
In-Reply-To: <443601@nixpkgs.nixlore.dev>
References: <443601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443601/commits/48d7ac0d04e893fd779d66a0a24b4c65eb598007
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/prompt-toolkit/python-prompt-toolkit/blob/3.0.52/CHANGELOG
---
 pkgs/development/python-modules/prompt-toolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
index 415d869aa48a..b88ff4b53bab 100644
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "prompt-toolkit";
-  version = "3.0.51";
+  version = "3.0.52";
   pyproject = true;
 
   src = fetchPypi {
     pname = "prompt_toolkit";
     inherit version;
-    hash = "sha256-kxoWLjsn/JDIbxtIux+yxSjCdhR15XycBt4TMRx7VO0=";
+    hash = "sha256-KM3hkpKcjnMh3oXeHdvnNvE3UUiwLy4X7dhABCsb6FU=";
   };
 
   postPatch = ''
