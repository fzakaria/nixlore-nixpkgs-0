From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pritunl-client: 1.3.4275.94 -> 1.4.4752.50
Date: Wed, 07 Oct 2026 06:18:51 +0000
Message-ID: <571193.patch.1184185c5e02@nixpkgs.nixlore.dev>
In-Reply-To: <571193@nixpkgs.nixlore.dev>
References: <571193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571193/commits/1184185c5e02b407bf4dc1de019c05dc6e8e759e
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pr/pritunl-client/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/pritunl-client/package.nix b/pkgs/by-name/pr/pritunl-client/package.nix
index fde1d5b3981a..5239bea2ade7 100644
--- a/pkgs/by-name/pr/pritunl-client/package.nix
+++ b/pkgs/by-name/pr/pritunl-client/package.nix
@@ -21,12 +21,12 @@
   withWireguard ? stdenv.hostPlatform.isLinux,
 }:
 let
-  version = "1.3.4275.94";
+  version = "1.4.4752.50";
   src = fetchFromGitHub {
     owner = "pritunl";
     repo = "pritunl-client";
     rev = version;
-    sha256 = "sha256-a1arRI4qQy5niKV8JAyusAjheMa/LtEXPZGhngsH+TU=";
+    sha256 = "sha256-BJWm+nuqt9+wqmFsYqJap9vHvMQIusCnH4k8UzBjfbs=";
   };
 
   cli = buildGoModule {
@@ -34,7 +34,7 @@ let
     inherit version src;
 
     modRoot = "cli";
-    vendorHash = "sha256-xozdrNKBgrrCZ5WYHGWKOuuGrEhx/VzOKLZTGq3scoo=";
+    vendorHash = "sha256-2QR6WDg/y4fScK5Z/Z+M3H8G5Rlwi2RlrkhNBv6mYM0=";
 
     postInstall = ''
       mv $out/bin/cli $out/bin/pritunl-client
@@ -47,7 +47,7 @@ let
     inherit version src;
 
     modRoot = "service";
-    vendorHash = "sha256-3dgBiCqWj+nwWn9mFARBKIpgjn2aJYvVUrqMIzhToQs=";
+    vendorHash = "sha256-Zdu3Sx/YIEPOohVgkRaT2cnLmY+96Lu8kl1ZC91e/xU=";
 
     nativeBuildInputs = [ makeWrapper ];
 
