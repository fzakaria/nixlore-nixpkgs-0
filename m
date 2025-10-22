From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3.pkgs.pymorphy2-dicts-ru: explicitly set doCheck
Date: Wed, 22 Oct 2025 08:56:58 +0000
Message-ID: <454488.patch.c604a0e318a7@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/c604a0e318a727fb14a24a627410027b8aee6aa6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
index cbf27c7bdc32..9155377b120a 100644
--- a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
+++ b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
@@ -14,6 +14,9 @@ buildPythonPackage rec {
     hash = "sha256-eMrQOtymBQIavTh6Oy61FchRuG6UaCoe8jVKLHT8wZY=";
   };
 
+  # has no tests
+  doCheck = false;
+
   pythonImportsCheck = [ "pymorphy2_dicts_ru" ];
 
   meta = {
