From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sanjuuni: unbreak on darwin
Date: Tue, 01 Dec 2026 14:04:15 +0000
Message-ID: <596122.patch.a4a8c7d0a576@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122/commits/a4a8c7d0a576d965f8a1a6372f30e4e5ddbde69e
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/sa/sanjuuni/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sa/sanjuuni/package.nix b/pkgs/by-name/sa/sanjuuni/package.nix
index 861843b659e2..61e5f4fe0d5b 100644
--- a/pkgs/by-name/sa/sanjuuni/package.nix
+++ b/pkgs/by-name/sa/sanjuuni/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/MCJack123/sanjuuni/releases/tag/${finalAttrs.version}";
     maintainers = [ lib.maintainers.tomodachi94 ];
     license = lib.licenses.gpl2Plus;
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "sanjuuni";
   };
 })
