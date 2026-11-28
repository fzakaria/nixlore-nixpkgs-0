From: "jthulhu" <jthulhu@2mon.ad>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tola: new maintainer jthulhu
Date: Sat, 28 Nov 2026 19:22:17 +0000
Message-ID: <594681.patch.c941d34eaebd@nixpkgs.nixlore.dev>
In-Reply-To: <594681@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681/commits/c941d34eaebddc0055e3313ce20b41b05f5ebd34
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tola/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index 259c8e5a9e1a..c0c7d9f38c47 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       kawayww
       matthiasbeyer
+      jthulhu
     ];
   };
 })
