From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smtpdfix: 0.5.2 -> 0.5.3
Date: Tue, 25 Nov 2025 04:25:56 +0000
Message-ID: <464797.patch.4e769c9c1b73@nixpkgs.nixlore.dev>
In-Reply-To: <464797@nixpkgs.nixlore.dev>
References: <464797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464797/commits/4e769c9c1b732721ac52443e19fabcda57d03ca2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smtpdfix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smtpdfix/default.nix b/pkgs/development/python-modules/smtpdfix/default.nix
index 9c6078c3a048..412b959234a3 100644
--- a/pkgs/development/python-modules/smtpdfix/default.nix
+++ b/pkgs/development/python-modules/smtpdfix/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "smtpdfix";
-  version = "0.5.2";
+  version = "0.5.3";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5NGs6Q83EqGRJ+2IdOaXqGFIwfSNKy2wwHIJaOjj7JU=";
+    hash = "sha256-LqSbIv4ITJy5KlLlboNRx1PJhe7PcTx38IUW7F4uf9A=";
   };
 
   nativeBuildInputs = [ setuptools ];
