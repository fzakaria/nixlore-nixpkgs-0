From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages.keysmith: add kirigami-addons dependency
Date: Thu, 09 Oct 2025 20:46:15 +0000
Message-ID: <450440.patch.5c71b0817e24@nixpkgs.nixlore.dev>
In-Reply-To: <450440@nixpkgs.nixlore.dev>
References: <450440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450440/commits/5c71b0817e2404f1399bfcdd0a2086d223452e36
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was actually there the whole time.
---
 pkgs/kde/gear/keysmith/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/keysmith/default.nix b/pkgs/kde/gear/keysmith/default.nix
index d73c66fdd6f3..2e65c6572a34 100644
--- a/pkgs/kde/gear/keysmith/default.nix
+++ b/pkgs/kde/gear/keysmith/default.nix
@@ -1,6 +1,7 @@
 {
   mkKdeDerivation,
   qtsvg,
+  kirigami-addons,
   pkg-config,
   libsodium,
 }:
@@ -14,6 +15,7 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtsvg
+    kirigami-addons
     libsodium
   ];
   meta.mainProgram = "keysmith";
