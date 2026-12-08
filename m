From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.189.2 -> 1.189.4
Date: Tue, 08 Dec 2026 07:50:49 +0000
Message-ID: <599104.patch.03bc6bef2481@nixpkgs.nixlore.dev>
In-Reply-To: <599104@nixpkgs.nixlore.dev>
References: <599104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599104/commits/03bc6bef248193aaa308993067c2aa004095fa6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.189.2...v1.189.4

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.189.4
---
 pkgs/by-name/qo/qovery-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 3dd3068aa4c4..88d72a84de1c 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.189.2";
+  version = "1.189.4";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c0Tc6Sk3B1RrPzBCtOosnaijfv1U98U9B1NMJgtW5Fs=";
+    hash = "sha256-rx54+EGYFzpsjdW9yOFfR++bkTHfW0I+3RwVZTXO6aU=";
   };
 
-  vendorHash = "sha256-5rNs85K1lnvsYjvI2KsgYsw6Fxxe83sf/qX+HAVbDEA=";
+  vendorHash = "sha256-N+LGNeqo0rEa+XHO8lDU+t5b9gbQg60xVga8kBn3Yw4=";
 
   env.CGO_ENABLED = 0;
 
