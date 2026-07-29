From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] nixos-vars: Bump python version nixos-vars: nixos-vars: Path.copy was added in this version
Date: Wed, 29 Jul 2026 18:51:39 +0000
Message-ID: <547171.patch.15ba998cd9cd@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/15ba998cd9cd1854fe36196cb464d634dca6127a
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-vars/shell.nix b/pkgs/by-name/ni/nixos-vars/shell.nix
index 756ec71fc589..e4fff7abc077 100644
--- a/pkgs/by-name/ni/nixos-vars/shell.nix
+++ b/pkgs/by-name/ni/nixos-vars/shell.nix
@@ -7,7 +7,7 @@ in
 }:
 pkgs.mkShell {
   packages = [
-    pkgs.python3
+    pkgs.python314
     pkgs.bubblewrap
     pkgs.ruff # Formatter
   ];
