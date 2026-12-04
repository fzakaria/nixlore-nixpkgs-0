From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.189.1 -> 1.189.2
Date: Fri, 04 Dec 2026 16:25:38 +0000
Message-ID: <597553.patch.fbc246c1a0fa@nixpkgs.nixlore.dev>
In-Reply-To: <597553@nixpkgs.nixlore.dev>
References: <597553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597553/commits/fbc246c1a0fa089500372621e5b46140d007da2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.189.1...v1.189.2

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.189.2
---
 pkgs/by-name/qo/qovery-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 8fe2673c3d52..3dd3068aa4c4 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.189.1";
+  version = "1.189.2";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q6YJBAP0TypGCzhspUD1J/id94kpCIXt+ZiypseNuNI=";
+    hash = "sha256-c0Tc6Sk3B1RrPzBCtOosnaijfv1U98U9B1NMJgtW5Fs=";
   };
 
   vendorHash = "sha256-5rNs85K1lnvsYjvI2KsgYsw6Fxxe83sf/qX+HAVbDEA=";
