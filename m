From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: 7.10.5 -> 7.10.7
Date: Fri, 15 May 2026 16:59:40 +0000
Message-ID: <520560.patch.817767b8eb54@nixpkgs.nixlore.dev>
In-Reply-To: <520560@nixpkgs.nixlore.dev>
References: <520560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520560/commits/817767b8eb548596c038b35643ecacf3d61867b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpqxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index e98cfecd72c4..7d35abc29f8c 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -14,13 +14,13 @@
 # Should be solved when libpqxx 8.x is released.
 gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "libpqxx";
-  version = "7.10.5";
+  version = "7.10.7";
 
   src = fetchFromGitHub {
     owner = "jtv";
     repo = "libpqxx";
     rev = finalAttrs.version;
-    hash = "sha256-QlzP/4ze9PFdadkcCxppVeOAKYGscrc4Db52xHcbPIA=";
+    hash = "sha256-A33Z6xSIReYHHS3KerBSDTuo59tixduxXVEMfa/2I7A=";
   };
 
   outputs = [
