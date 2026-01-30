From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2026-01-22 -> 0-unstable-2026-01-27
Date: Fri, 30 Jan 2026 11:01:40 +0000
Message-ID: <485291.patch.ff81790a15cf@nixpkgs.nixlore.dev>
In-Reply-To: <485291@nixpkgs.nixlore.dev>
References: <485291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485291/commits/ff81790a15cf38a8e000587c83b10185b68e0413
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 66a33eca2d60..3c9a551458e9 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "solanum";
-  version = "0-unstable-2026-01-22";
+  version = "0-unstable-2026-01-27";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "fd89d4e837fe2e98cb273c340ddf4762ce1eb070";
-    hash = "sha256-QMGbNCWbg6ODZHVM+A2hwm/okIXGYULCS2nZrGX2xco=";
+    rev = "852bef71f56d206aa224231589849c4c9be81867";
+    hash = "sha256-hPlWOHplf6mOMmSX5DWY8kw6YNskTE6YYVqEmGsrnxs=";
   };
 
   patches = [
