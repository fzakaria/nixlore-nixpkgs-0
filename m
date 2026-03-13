From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-pi: mark as broken
Date: Fri, 13 Mar 2026 16:07:58 +0000
Message-ID: <499600.patch.facbf0c80670@nixpkgs.nixlore.dev>
In-Reply-To: <499600@nixpkgs.nixlore.dev>
References: <499600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499600/commits/facbf0c80670c00014e081104469a211b08524e3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has been broken for over a month
---
 pkgs/by-name/so/sonic-pi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
index caade728fd53..1b9552f3e048 100644
--- a/pkgs/by-name/so/sonic-pi/package.nix
+++ b/pkgs/by-name/so/sonic-pi/package.nix
@@ -274,5 +274,6 @@ stdenv.mkDerivation (finalAttrs: {
       sohalt
     ];
     platforms = lib.platforms.linux;
+    broken = true;
   };
 })
