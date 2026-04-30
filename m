From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.vicious: update changelog url
Date: Thu, 30 Apr 2026 11:14:42 +0000
Message-ID: <515033.patch.3d23c0560a2f@nixpkgs.nixlore.dev>
In-Reply-To: <515033@nixpkgs.nixlore.dev>
References: <515033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515033/commits/3d23c0560a2f960755e738f41995c131ea78bfcc
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

contributes to #514132
---
 pkgs/top-level/lua-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 89c6ac6d182a..91ba3125b977 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -281,8 +281,8 @@ rec {
 
       meta = {
         description = "Modular widget library for the awesome window manager";
-        homepage = "https://vicious.rtfd.io";
-        changelog = "https://vicious.rtfd.io/en/v${version}/changelog.html";
+        homepage = "https://vicious.readthedocs.io";
+        changelog = "https://vicious.readthedocs.io/changelog.html";
         license = lib.licenses.gpl2Plus;
         maintainers = with lib.maintainers; [
           makefu
