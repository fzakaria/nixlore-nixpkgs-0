From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttchat: 0.1.10 -> 0.1.11
Date: Wed, 30 Sep 2026 12:39:32 +0000
Message-ID: <568647.patch.e732aaf2100c@nixpkgs.nixlore.dev>
In-Reply-To: <568647@nixpkgs.nixlore.dev>
References: <568647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568647/commits/e732aaf2100ce986cdfaa3cc27fbac6481c168b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttchat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttchat/package.nix b/pkgs/by-name/tt/ttchat/package.nix
index 6381f73f6ce9..5c5a58dff703 100644
--- a/pkgs/by-name/tt/ttchat/package.nix
+++ b/pkgs/by-name/tt/ttchat/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ttchat";
-  version = "0.1.10";
+  version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "atye";
     repo = "ttchat";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ezlqji/j6nyCzc1jrfB1MZR4ugKAa5D5CL6wfuP6PsY=";
+    hash = "sha256-JQprOoC/+FlKOBlBAjKTU7vwNSIz6bE4euw7fHxbIAU=";
   };
 
-  vendorHash = "sha256-6GcbEGC1O+lcTO+GsaVXOO69yIHMPywXJy7OFX15/eI=";
+  vendorHash = "sha256-0/VmQahglmGgdmCR/iRMM3S0cSMt4LLgN1zU9/IWZDA=";
 
   meta = {
     description = "Connect to a Twitch channel's chat from your terminal";
