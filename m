From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] home-assistant-custom-lovelace-modules.versatile-thermostat-ui-card: 3.4.0 -> 3.5.1
Date: Fri, 23 Oct 2026 20:24:43 +0000
Message-ID: <578029.patch.9ecf849f4622@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/9ecf849f4622e8807c65fddbbe03073cc4cea079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmcollin78/versatile-thermostat-ui-card/compare/3.4.0...3.5.1

Changelog: https://github.com/jmcollin78/versatile-thermostat-ui-card/releases/tag/3.5.1
---
 .../versatile-thermostat-ui-card/package.nix                  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix
index 1f825f37fe79..2fa496a969a5 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "versatile-thermostat-ui-card";
-  version = "3.4.0";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "jmcollin78";
     repo = "versatile-thermostat-ui-card";
     rev = "${version}";
-    hash = "sha256-N3v5VD0XdvKlMyMvyJ4gXB2yRt3qfJpngbzLdTGy5Ec=";
+    hash = "sha256-NpuDBj0HHq1XG6xZr8HiFdr7VZK/oA2QknXKzUfq4Ds=";
   };
 
   npmFlags = [ "--legacy-peer-deps" ];
