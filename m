From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] xnec2c: unbreak on darwin
Date: Tue, 01 Dec 2026 13:00:47 +0000
Message-ID: <596097.patch.030bbdb0e309@nixpkgs.nixlore.dev>
In-Reply-To: <596097@nixpkgs.nixlore.dev>
References: <596097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596097/commits/030bbdb0e3097cf6d8cadb89c0308785c7f31ae1
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/xn/xnec2c/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
index 3911a4224ca1..5d70f871d1f8 100644
--- a/pkgs/by-name/xn/xnec2c/package.nix
+++ b/pkgs/by-name/xn/xnec2c/package.nix
@@ -46,8 +46,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     maintainers = [ ];
     platforms = lib.platforms.unix;
-
-    # Darwin support likely to be fixed upstream in the next release
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
