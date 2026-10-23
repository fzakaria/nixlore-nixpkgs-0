From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-drivers: remove me from maintainers
Date: Fri, 23 Oct 2026 17:20:23 +0000
Message-ID: <577956.patch.a3941bfc1532@nixpkgs.nixlore.dev>
In-Reply-To: <577956@nixpkgs.nixlore.dev>
References: <577956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577956/commits/a3941bfc1532e18030d86fb466a4a3565bcfe70f
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The device I used for testing this no longer exists
---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index d987319d0e22..36a939f04c94 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
       aprl
       blanky0230
       keksgesicht
-      xaverdh
       XBagon
       wetisobe
     ];
