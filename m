From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sillytavern: remove wrvsrx from maintainers
Date: Sat, 01 Aug 2026 14:46:47 +0000
Message-ID: <548102.patch.df08405b1a3d@nixpkgs.nixlore.dev>
In-Reply-To: <548102@nixpkgs.nixlore.dev>
References: <548102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548102/commits/df08405b1a3db2729e1690afee702c54bf64ed59
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use this module and am stepping down as a maintainer.
---
 nixos/modules/services/web-apps/sillytavern.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
index 4108a6eb3ae8..c60380445b89 100644
--- a/nixos/modules/services/web-apps/sillytavern.nix
+++ b/nixos/modules/services/web-apps/sillytavern.nix
@@ -11,10 +11,7 @@ let
   defaultGroup = "sillytavern";
 in
 {
-  meta.maintainers = [
-    lib.maintainers.wrvsrx
-    lib.maintainers.A1ca7raz
-  ];
+  meta.maintainers = [ lib.maintainers.A1ca7raz ];
 
   options = {
     services.sillytavern = {
