From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] node-red: add adamcstephens as maintainer
Date: Thu, 30 Jul 2026 13:09:26 +0000
Message-ID: <547397.patch.c5fa04bc0e6b@nixpkgs.nixlore.dev>
In-Reply-To: <547397@nixpkgs.nixlore.dev>
References: <547397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547397/commits/c5fa04bc0e6bb37c7a57863105a6086aa1e3664f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fd02eef582521a7d45c8c13b29702a2f47b7357)
---
 pkgs/by-name/no/node-red/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index 3292e4a8ac4e..8c5de834e61f 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -49,6 +49,9 @@ buildNpmPackage rec {
     homepage = "https://nodered.org/";
     license = lib.licenses.asl20;
     mainProgram = "node-red";
-    maintainers = with lib.maintainers; [ matthewcroughan ];
+    maintainers = with lib.maintainers; [
+      adamcstephens
+      matthewcroughan
+    ];
   };
 }
