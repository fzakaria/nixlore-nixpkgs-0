From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echoip: 0-unstable-2026-02-14 -> 0-unstable-2026-02-17
Date: Sun, 22 Feb 2026 14:29:10 +0000
Message-ID: <493043.patch.ca816caab4db@nixpkgs.nixlore.dev>
In-Reply-To: <493043@nixpkgs.nixlore.dev>
References: <493043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493043/commits/ca816caab4db79539eff32a41e0bafbe90897f89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 076d493dcef23056a13af9b5fd41ab12b42051f4)
---
 pkgs/by-name/ec/echoip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/echoip/package.nix b/pkgs/by-name/ec/echoip/package.nix
index 506ea3784e05..c606f2fa1bd3 100644
--- a/pkgs/by-name/ec/echoip/package.nix
+++ b/pkgs/by-name/ec/echoip/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule {
   pname = "echoip";
-  version = "0-unstable-2026-02-14";
+  version = "0-unstable-2026-02-17";
 
   src = fetchFromGitHub {
     owner = "mpolden";
     repo = "echoip";
-    rev = "0405a55f7d0007c72aaf88e449b8416a62f16772";
-    hash = "sha256-oMxbFyFQ1VYXgUU3wkDrfmIku8uigvF3bJInGNQAZkc=";
+    rev = "c3394af786b05879fc1219eb0d33b82b8dd806b0";
+    hash = "sha256-L1cLLEhPGtLYaJcbc26YPuUCZh8pmbceIWQ5iIEh4i4=";
   };
 
   vendorHash = "sha256-gNXu1yfvJnviPDeG0oNJ9MD5R93rjEV/n8hrADi8ZnM=";
