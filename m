From: "Doridian" <git@doridian.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktxp: Add missing pyyaml dependency
Date: Fri, 28 Nov 2025 03:18:35 +0000
Message-ID: <465802.patch.409223f946ad@nixpkgs.nixlore.dev>
In-Reply-To: <465802@nixpkgs.nixlore.dev>
References: <465802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465802/commits/409223f946ad239655ec0414b31d6c087a86db77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e620037869c8903d21d5726faef352c9e1f26ab1)
---
 pkgs/by-name/mk/mktxp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 9a6dd83f98a6..3c2c4855bb8e 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication {
     speedtest-cli
     waitress
     packaging
+    pyyaml
   ];
 
   meta = {
