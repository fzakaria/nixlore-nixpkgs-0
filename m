From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solaar: add Svenum as maintainer
Date: Thu, 27 Aug 2026 08:26:13 +0000
Message-ID: <556960.patch.7c2fd348debc@nixpkgs.nixlore.dev>
In-Reply-To: <556960@nixpkgs.nixlore.dev>
References: <556960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556960/commits/7c2fd348debc5fd7208d157d92dacf20d031ec41
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solaar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index a38cadd5856c..b61af821e2b5 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -129,6 +129,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ysndr
       oxalica
       ilkecan
+      Svenum
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
