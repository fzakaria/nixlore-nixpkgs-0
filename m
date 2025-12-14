From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] speechd: add `--with-flite` option
Date: Sun, 14 Dec 2025 17:35:02 +0000
Message-ID: <470797.patch.4ed122fa8ff5@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797/commits/4ed122fa8ff516092ef34e70404826be49d8fbbb
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this option was missing

it comes from here:
https://github.com/brailcom/speechd/blob/fbdb6b0bf25e1ec105d5d76e8fcd8a118e97c582/configure.ac#L241
---
 pkgs/by-name/sp/speechd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 8ef57afd19af..5de03a52e775 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
       (withFeature withAlsa "alsa")
       (withFeature withOss "oss")
       (withFeature withEspeak "espeak-ng")
+      (withFeature withFlite "flite")
       (withFeature withPico "pico")
     ];
 
