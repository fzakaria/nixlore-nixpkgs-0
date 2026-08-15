From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshrss-extensions: fix various versions
Date: Sat, 15 Aug 2026 22:33:23 +0000
Message-ID: <553140.patch.52db72cb0105@nixpkgs.nixlore.dev>
In-Reply-To: <553140@nixpkgs.nixlore.dev>
References: <553140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553140/commits/52db72cb0105bac953f6e726f827fef0a3498a47
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/freshrss/extensions/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/web-apps/freshrss/extensions/default.nix b/pkgs/servers/web-apps/freshrss/extensions/default.nix
index 8b3d2831e471..b6023858ec4d 100644
--- a/pkgs/servers/web-apps/freshrss/extensions/default.nix
+++ b/pkgs/servers/web-apps/freshrss/extensions/default.nix
@@ -9,7 +9,7 @@
 let
   buildFreshRssExtension = (callPackage ./freshrss-utils.nix { }).buildFreshRssExtension;
 
-  official_extensions_version = "unstable-2025-12-26";
+  official_extensions_rev_date = "2025-12-26";
   official_extensions_src = fetchFromGitHub {
     owner = "FreshRSS";
     repo = "Extensions";
@@ -41,7 +41,7 @@ let
       demo = buildFreshRssExtension {
         FreshRssExtUniqueId = "Demo";
         pname = "demo";
-        version = "unstable-2023-12-22";
+        version = "0.1-unstable-2023-12-22";
         src = fetchFromGitHub {
           owner = "FreshRSS";
           repo = "xExtension-Demo";
@@ -96,7 +96,7 @@ let
       title-wrap = buildFreshRssExtension {
         FreshRssExtUniqueId = "TitleWrap";
         pname = "title-wrap";
-        version = official_extensions_version;
+        version = "0.3.1-unstable-${official_extensions_rev_date}";
         src = official_extensions_src;
         sourceRoot = "${official_extensions_src.name}/xExtension-TitleWrap";
         meta = {
@@ -110,7 +110,7 @@ let
       unsafe-auto-login = buildFreshRssExtension {
         FreshRssExtUniqueId = "UnsafeAutologin";
         pname = "unsafe-auto-login";
-        version = official_extensions_version;
+        version = "1.0.0-unstable-${official_extensions_rev_date}";
         src = official_extensions_src;
         sourceRoot = "${official_extensions_src.name}/xExtension-UnsafeAutologin";
         meta = {
@@ -124,7 +124,7 @@ let
       youtube = buildFreshRssExtension {
         FreshRssExtUniqueId = "YouTube";
         pname = "youtube";
-        version = official_extensions_version;
+        version = "1.1.0-unstable-${official_extensions_rev_date}";
         src = official_extensions_src;
         sourceRoot = "${official_extensions_src.name}/xExtension-YouTube";
         meta = {
