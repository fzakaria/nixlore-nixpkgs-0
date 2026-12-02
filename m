From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] minc_tools: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:30 +0000
Message-ID: <596464.patch.9fed95051fcf@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/9fed95051fcf20ede40b6342591d32b66c4e3320
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/mi/minc_tools/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/minc_tools/package.nix b/pkgs/by-name/mi/minc_tools/package.nix
index 0baa08b201bd..7946451c5435 100644
--- a/pkgs/by-name/mi/minc_tools/package.nix
+++ b/pkgs/by-name/mi/minc_tools/package.nix
@@ -84,6 +84,5 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ bcdarwin ];
     platforms = lib.platforms.unix;
     license = lib.licenses.free;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
