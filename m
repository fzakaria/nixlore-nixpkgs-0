From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gav: add iedame to maintainers
Date: Fri, 20 Nov 2026 23:20:11 +0000
Message-ID: <591064.patch.90cdf3f80f77@nixpkgs.nixlore.dev>
In-Reply-To: <591064@nixpkgs.nixlore.dev>
References: <591064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591064/commits/90cdf3f80f77e9f5ee1c7464ec7edf9cb3f1bed7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gav/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/gav/package.nix b/pkgs/by-name/ga/gav/package.nix
index 275385ceb727..5126dc1bda6c 100644
--- a/pkgs/by-name/ga/gav/package.nix
+++ b/pkgs/by-name/ga/gav/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gav";
     homepage = "https://github.com/ctrl-z-bg/gav";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.linux;
   };
 })
