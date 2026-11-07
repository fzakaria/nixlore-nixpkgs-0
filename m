From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-sendxmpp: 0.17.0 -> 0.17.1
Date: Sat, 07 Nov 2026 10:19:06 +0000
Message-ID: <584366.patch.aa8c01d3fe9e@nixpkgs.nixlore.dev>
In-Reply-To: <584366@nixpkgs.nixlore.dev>
References: <584366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584366/commits/aa8c01d3fe9e7ff54e83e9997d277e4c9da8437f
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog: https://salsa.debian.org/mdosch/go-sendxmpp/-/blob/v0.17.1+build2/CHANGELOG.md
---
 pkgs/by-name/go/go-sendxmpp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/go-sendxmpp/package.nix b/pkgs/by-name/go/go-sendxmpp/package.nix
index 22e7f47e497a..7e9caa1c2bd3 100644
--- a/pkgs/by-name/go/go-sendxmpp/package.nix
+++ b/pkgs/by-name/go/go-sendxmpp/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-sendxmpp";
-  version = "0.17.0";
+  version = "0.17.1";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "mdosch";
     repo = "go-sendxmpp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6/Eb0Ydhox1vqho9kI0Pc0D+ZPnARoFNK4b86OW//IY=";
+    tag = "v${finalAttrs.version}+build2";
+    hash = "sha256-MDZvZsJGdz7yJIp6Dn5hpfe5cjY+wX1OegrUo7CPXJw=";
   };
 
-  vendorHash = "sha256-+0U7XXKVmeKWcaAMhbD96WLJkkupaOOIX4pyakZz1Z4=";
+  vendorHash = "sha256-6LD3C9kh/MpqfV2ti9yLB6hGrYkYX+piqxFzmWzLwL0=";
 
   passthru = {
     tests = { inherit (nixosTests) ejabberd prosody; };
