From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gauge, gaugePlugins.*: remove myself from maintainers
Date: Mon, 08 Jun 2026 10:02:50 +0000
Message-ID: <529462.patch.0591fd54d317@nixpkgs.nixlore.dev>
In-Reply-To: <529462@nixpkgs.nixlore.dev>
References: <529462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529462/commits/0591fd54d317249ae0e6bd0c20a22a01e34c8815
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gauge-unwrapped/package.nix           | 1 -
 pkgs/by-name/ga/gauge/plugins/dotnet/default.nix      | 2 +-
 pkgs/by-name/ga/gauge/plugins/go/default.nix          | 2 +-
 pkgs/by-name/ga/gauge/plugins/html-report/default.nix | 2 +-
 pkgs/by-name/ga/gauge/plugins/java/default.nix        | 2 +-
 pkgs/by-name/ga/gauge/plugins/js/default.nix          | 2 +-
 pkgs/by-name/ga/gauge/plugins/ruby/default.nix        | 2 +-
 pkgs/by-name/ga/gauge/plugins/screenshot/default.nix  | 2 +-
 pkgs/by-name/ga/gauge/plugins/xml-report/default.nix  | 2 +-
 9 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ga/gauge-unwrapped/package.nix b/pkgs/by-name/ga/gauge-unwrapped/package.nix
index 290065a95f34..1991fadd7378 100644
--- a/pkgs/by-name/ga/gauge-unwrapped/package.nix
+++ b/pkgs/by-name/ga/gauge-unwrapped/package.nix
@@ -35,7 +35,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       vdemeester
-      marie
     ];
   };
 })
diff --git a/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix b/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
index 26e2efe38f55..f7af223bb884 100644
--- a/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
@@ -19,7 +19,7 @@ makeGaugePlugin {
     description = "Gauge plugin that lets you write tests in C#";
     homepage = "https://github.com/getgauge/gauge-dotnet/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     inherit (gauge-unwrapped.meta) platforms;
   };
diff --git a/pkgs/by-name/ga/gauge/plugins/go/default.nix b/pkgs/by-name/ga/gauge/plugins/go/default.nix
index 14be396ef086..09b89bb82f7d 100644
--- a/pkgs/by-name/ga/gauge/plugins/go/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/go/default.nix
@@ -13,7 +13,7 @@ makeGaugePlugin {
     description = "Gauge plugin that lets you write tests in Go";
     homepage = "https://github.com/getgauge-contrib/gauge-go";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ga/gauge/plugins/html-report/default.nix b/pkgs/by-name/ga/gauge/plugins/html-report/default.nix
index 8083b1cbd877..4d07f023de9b 100644
--- a/pkgs/by-name/ga/gauge/plugins/html-report/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/html-report/default.nix
@@ -13,7 +13,7 @@ makeGaugePlugin {
     description = "HTML report generation plugin for Gauge";
     homepage = "https://github.com/getgauge/html-report/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ga/gauge/plugins/java/default.nix b/pkgs/by-name/ga/gauge/plugins/java/default.nix
index 27a94cdf8aed..95843d20f914 100644
--- a/pkgs/by-name/ga/gauge/plugins/java/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/java/default.nix
@@ -13,7 +13,7 @@ makeGaugePlugin {
     description = "Gauge plugin that lets you write tests in Java";
     homepage = "https://github.com/getgauge/gauge-java/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [
       # Native binary written in go
       binaryNativeCode
diff --git a/pkgs/by-name/ga/gauge/plugins/js/default.nix b/pkgs/by-name/ga/gauge/plugins/js/default.nix
index afe8454794ed..7af057045b3e 100644
--- a/pkgs/by-name/ga/gauge/plugins/js/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/js/default.nix
@@ -37,7 +37,7 @@ buildNpmPackage rec {
     description = "Gauge plugin that lets you write tests in JavaScript";
     homepage = "https://github.com/getgauge/gauge-js/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     inherit (gauge-unwrapped.meta) platforms;
   };
 }
diff --git a/pkgs/by-name/ga/gauge/plugins/ruby/default.nix b/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
index 017dbf3b6b8c..3754cd9f617a 100644
--- a/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
@@ -13,7 +13,7 @@ makeGaugePlugin {
     description = "Gauge plugin that lets you write tests in Ruby";
     homepage = "https://github.com/getgauge/gauge-ruby/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix b/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
index 26ac34983776..b769266051a3 100644
--- a/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
@@ -13,7 +13,7 @@ makeGaugePlugin {
     description = "Gauge plugin to take screenshots";
     homepage = "https://github.com/getgauge/gauge_screenshot/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-darwin"
diff --git a/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix b/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix
index 154c2f3de244..4335ff94fc35 100644
--- a/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix
@@ -13,7 +13,7 @@ makeGaugePlugin {
     description = "XML report generation plugin for Gauge";
     homepage = "https://github.com/getgauge/xml-report/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
+    maintainers = [ ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = [
       "x86_64-darwin"
