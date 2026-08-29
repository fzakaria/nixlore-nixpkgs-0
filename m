From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] har-to-k6: 0.14.15 -> 0.14.16
Date: Sat, 29 Aug 2026 05:08:25 +0000
Message-ID: <557605.patch.a41f6b25e5d2@nixpkgs.nixlore.dev>
In-Reply-To: <557605@nixpkgs.nixlore.dev>
References: <557605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557605/commits/a41f6b25e5d2fc488a7eb0ae2fd9eba0b8d3ab6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/har-to-k6/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/har-to-k6/package.nix b/pkgs/by-name/ha/har-to-k6/package.nix
index ef90a297f613..f3ec88117d5e 100644
--- a/pkgs/by-name/ha/har-to-k6/package.nix
+++ b/pkgs/by-name/ha/har-to-k6/package.nix
@@ -8,18 +8,18 @@
 
 buildNpmPackage rec {
   pname = "har-to-k6";
-  version = "0.14.15";
+  version = "0.14.16";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "har-to-k6";
     tag = "v${version}";
-    hash = "sha256-8cMq0fWBRPR9SmPMSgjulA//BN91xZbFVPCYxxULRKQ=";
+    hash = "sha256-7Y7iiRGZJrTiqK6WXAI2pTyqYcJACKP0crdwiMjXIvo=";
   };
 
   dontNpmBuild = true;
 
-  npmDepsHash = "sha256-7YPlXrBxO3Zdm+3vkHdcCABV1dUJ6BCPwCZ4IFKZjT4=";
+  npmDepsHash = "sha256-eV8KG9pjUXy/Qmpc0+0I3muxDlWHU+a5dRmqenb3GGs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
