From: "chansuke" <501052+chansuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paseo: add NixOS test to passthru.tests
Date: Sat, 14 Nov 2026 03:12:25 +0000
Message-ID: <587943.patch.7cc54d508c6d@nixpkgs.nixlore.dev>
In-Reply-To: <587943@nixpkgs.nixlore.dev>
References: <587943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587943/commits/7cc54d508c6d80acf788368b83c6ce2c7eb4b816
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/paseo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index c081e7f4be00..d9518bc58e70 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -7,6 +7,7 @@
   libuv,
   makeWrapper,
   nix-update-script,
+  nixosTests,
   nodejs_26,
   python3,
   stdenv,
@@ -113,6 +114,7 @@ buildNpmPackage (finalAttrs: {
         version
         ;
     };
+    tests.nixos = nixosTests.paseo;
     updateScript = nix-update-script { };
   };
 
