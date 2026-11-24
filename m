From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dae: 2.1.1 -> 2.1.3
Date: Tue, 24 Nov 2026 11:15:15 +0000
Message-ID: <592522.patch.91389f10ee35@nixpkgs.nixlore.dev>
In-Reply-To: <592522@nixpkgs.nixlore.dev>
References: <592522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592522/commits/91389f10ee351a0158c78426d81fd6849014a339
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dae/package.nix b/pkgs/by-name/da/dae/package.nix
index a407f36aa2cb..df048ffc5649 100644
--- a/pkgs/by-name/da/dae/package.nix
+++ b/pkgs/by-name/da/dae/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dae";
-  version = "2.1.1";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "daeuniverse";
     repo = "dae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Gls/lFhOjzfPisgWS96mEevI0mMtQ139Zf4NIik2X8=";
+    hash = "sha256-SAPTkZUqOKMmOAYvc0pTfXPmefRNJiPi0KVkzomBGmQ=";
     fetchSubmodules = true;
   };
 
