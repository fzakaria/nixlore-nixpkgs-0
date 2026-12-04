From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/tests/mysql-autobackup: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:32 +0000
Message-ID: <597674.patch.f96961c5e387@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/f96961c5e3870295d80117ca0a356337ec98f77b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mysql/mysql-autobackup.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/mysql/mysql-autobackup.nix b/nixos/tests/mysql/mysql-autobackup.nix
index a28475e84a67..1b5b45682061 100644
--- a/nixos/tests/mysql/mysql-autobackup.nix
+++ b/nixos/tests/mysql/mysql-autobackup.nix
@@ -17,7 +17,6 @@ let
     }:
     makeTest {
       name = "${name}-automysqlbackup";
-      meta.maintainers = [ lib.maintainers.aanderse ];
 
       nodes.machine = {
         services = {
