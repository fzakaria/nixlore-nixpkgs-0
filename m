From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.modsecurity: 1.0.3-unstable-2025-02-17 -> 1.0.4
Date: Sun, 02 Aug 2026 14:01:26 +0000
Message-ID: <548422.patch.8653e9f5b2fe@nixpkgs.nixlore.dev>
In-Reply-To: <548422@nixpkgs.nixlore.dev>
References: <548422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548422/commits/8653e9f5b2fe06790a9af53f7fc9e4b396e57632
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/modsecurity/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/modsecurity/package.nix b/pkgs/servers/http/nginx/modules/modsecurity/package.nix
index 43b18cb900a4..ec3cd5fa0d3c 100644
--- a/pkgs/servers/http/nginx/modules/modsecurity/package.nix
+++ b/pkgs/servers/http/nginx/modules/modsecurity/package.nix
@@ -12,13 +12,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "modsecurity";
-  version = "1.0.3-unstable-2025-02-17";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "ModSecurity-nginx";
-    rev = "0b4f0cf38502f34a30c8543039f345cfc075670d";
-    hash = "sha256-P3IwKFR4NbaMXYY+O9OHfZWzka4M/wr8sJpX94LzQTU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pOHn4lHISqRspbRxtB4XpbEydeKVlXpvEVHzSbuLp/s=";
   };
 
   buildInputs = [
@@ -32,7 +32,7 @@ mkNginxPlugin (finalAttrs: {
 
   meta = {
     description = "Open source, cross platform web application firewall (WAF)";
-    homepage = "https://github.com/owasp-modsecurity/ModSecurity";
+    homepage = "https://github.com/owasp-modsecurity/ModSecurity-nginx";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
