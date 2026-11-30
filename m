From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mailparse: 3.2.0 -> 3.2.1
Date: Mon, 30 Nov 2026 12:18:00 +0000
Message-ID: <595535.patch.d2ff0fc55ecc@nixpkgs.nixlore.dev>
In-Reply-To: <595535@nixpkgs.nixlore.dev>
References: <595535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595535/commits/d2ff0fc55eccb7dd74581efbc06bdaabb270553e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67be2c44508a939400c2c6c21775d9bf7b6c0394)
---
 pkgs/development/php-packages/mailparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mailparse/default.nix b/pkgs/development/php-packages/mailparse/default.nix
index 090b8f93c2b5..12ae03b1f885 100644
--- a/pkgs/development/php-packages/mailparse/default.nix
+++ b/pkgs/development/php-packages/mailparse/default.nix
@@ -7,8 +7,8 @@
 buildPecl {
   pname = "mailparse";
 
-  version = "3.2.0";
-  hash = "sha256-zFERrhe/o278xe8j3PdbZQFZOsJkwZaq0+Oc1K12UzI=";
+  version = "3.2.1";
+  hash = "sha256-qfCSroTzLxUUmgmponi7INN5TL+1eJPqtJM4FNerL9U=";
 
   internalDeps = [ php.extensions.mbstring ];
   postConfigure = ''
