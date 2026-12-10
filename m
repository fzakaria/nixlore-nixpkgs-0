From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ssm-agent: 3.3.5226.0 -> 3.3.5828.0
Date: Thu, 10 Dec 2026 11:21:07 +0000
Message-ID: <600292.patch.bf25e1823766@nixpkgs.nixlore.dev>
In-Reply-To: <600292@nixpkgs.nixlore.dev>
References: <600292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600292/commits/bf25e18237668d79831e90496a3ea0129b40375f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5137afeb69bbaee697bf24b1c733b6cd624389e4)
---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index d72198e8c88e..61dcf5173b7a 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -43,13 +43,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "amazon-ssm-agent";
-  version = "3.3.5226.0";
+  version = "3.3.5828.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-ssm-agent";
     tag = finalAttrs.version;
-    hash = "sha256-iFk5wlcw6wnc3AjCdhFXxyNrCTdAWQNIYDFis2yTIlY=";
+    hash = "sha256-Hj6sDD+FXeJcQMRUtsueJfvso6hGX1vHq8rXi4nUReU=";
   };
 
   vendorHash = null;
