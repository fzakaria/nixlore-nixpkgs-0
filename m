From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] jfsw: unbreak on darwin
Date: Tue, 01 Dec 2026 14:04:14 +0000
Message-ID: <596122.patch.ba8e7661b07f@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122/commits/ba8e7661b07f1a1de52273e38dd76a51d16ff66e
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/jf/jfsw/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/jf/jfsw/package.nix b/pkgs/by-name/jf/jfsw/package.nix
index ce928fb45b0c..e94fb40c5f3c 100644
--- a/pkgs/by-name/jf/jfsw/package.nix
+++ b/pkgs/by-name/jf/jfsw/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "sw";
     maintainers = with lib.maintainers; [ moody ];
-    broken = stdenv.hostPlatform.isDarwin;
     inherit (SDL2.meta) platforms;
   };
 })
