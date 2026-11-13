From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] traccar: add myself as maintainer
Date: Fri, 13 Nov 2026 07:41:24 +0000
Message-ID: <587548.patch.06531fcd91d7@nixpkgs.nixlore.dev>
In-Reply-To: <587548@nixpkgs.nixlore.dev>
References: <587548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587548/commits/06531fcd91d78141c7c5ba9e3cb87f5f01572213
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this program as well and would like to adopt maintainership.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
(cherry picked from commit e666d4a6e002ea79d2c631332ce2c3e6eacad1a2)
---
 pkgs/by-name/tr/traccar/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
index 0755588361a6..f1e7c3790aa5 100644
--- a/pkgs/by-name/tr/traccar/package.nix
+++ b/pkgs/by-name/tr/traccar/package.nix
@@ -95,6 +95,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.asl20;
     mainProgram = "traccar";
-    maintainers = with lib.maintainers; [ frederictobiasc ];
+    maintainers = with lib.maintainers; [
+      frederictobiasc
+      ungeskriptet
+    ];
   };
 })
