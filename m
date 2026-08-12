From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yosys: add gonsolo to maintainers
Date: Wed, 12 Aug 2026 10:38:08 +0000
Message-ID: <551816.patch.272e12d0934c@nixpkgs.nixlore.dev>
In-Reply-To: <551816@nixpkgs.nixlore.dev>
References: <551816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551816/commits/272e12d0934c45b8471c6ba85873421e79e3a4d8
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/yo/yosys/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 81fe33e81d20..83db7e6a6c88 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
       shell
       thoughtpolice
       Luflosi
+      gonsolo
     ];
   };
 })
