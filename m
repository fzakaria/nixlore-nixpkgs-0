From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] electron-source.electron_41: 41.2.2 -> 41.3.0
Date: Fri, 24 Apr 2026 06:36:56 +0000
Message-ID: <513007.patch.e057c15a143d@nixpkgs.nixlore.dev>
In-Reply-To: <513007@nixpkgs.nixlore.dev>
References: <513007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513007/commits/e057c15a143de53ab868b5bcedd70ec0e55ff34e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.3.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.2.2...v41.3.0

(cherry picked from commit d9b19289e9492565033fb88497b842d6c5e0c043)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 12473a5114d3..9782b841607e 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2752,10 +2752,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-3ZAPYER2e3xNUYgwJiqG0K9EKkBx9mTnUpaNaD9FxQw=",
+                    "hash": "sha256-x3XSMSq1GuSTwQuOqbg9hCaMCoKx8UPGMDtJu5y1qfA=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v41.2.2"
+                    "tag": "v41.3.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3089,10 +3089,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-WJSNbXox5oT6WQXARbl9B+DcEaHrCpu96s5Pvq48bfE=",
+                    "hash": "sha256-Y4FP+AstENp1uTYBo8HeTRDwvKClTdrZ4RztLeHNP3k=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.14.1"
+                    "tag": "v24.15.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4056,7 +4056,7 @@
         },
         "electron_yarn_hash": "sha256-tPI7O7xlvDjU5+krILVB6JhLpftMq4Bn8+KIKMjBVgA=",
         "modules": "145",
-        "node": "24.14.1",
-        "version": "41.2.2"
+        "node": "24.15.0",
+        "version": "41.3.0"
     }
 }
