From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] davmail: Add shymega to maintainers
Date: Thu, 19 Mar 2026 16:14:03 +0000
Message-ID: <501349.patch.61dd16da9af2@nixpkgs.nixlore.dev>
In-Reply-To: <501349@nixpkgs.nixlore.dev>
References: <501349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501349/commits/61dd16da9af2d0ac5700176a712d3682c48d13c7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davmail/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index 71fe04d38e0f..e80be26e650e 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       peterhoeg
       doronbehar
+      shymega
     ];
     platforms = lib.platforms.all;
     mainProgram = "davmail";
