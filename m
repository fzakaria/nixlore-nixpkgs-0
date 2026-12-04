From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] colmena: add stepbrobd to maintainers
Date: Fri, 04 Dec 2026 22:40:48 +0000
Message-ID: <597706.patch.e58975ceda4e@nixpkgs.nixlore.dev>
In-Reply-To: <597706@nixpkgs.nixlore.dev>
References: <597706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597706/commits/e58975ceda4ee1c5f20cd0291b92502d1ad54c0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eac024b06f0c9fe7bca636e906aa80c865635912)
---
 pkgs/by-name/co/colmena/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colmena/package.nix b/pkgs/by-name/co/colmena/package.nix
index eb1c7792023b..747b2ae157b2 100644
--- a/pkgs/by-name/co/colmena/package.nix
+++ b/pkgs/by-name/co/colmena/package.nix
@@ -52,7 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     downloadPage = "https://github.com/nix-community/colmena";
     changelog = "https://github.com/nix-community/colmena/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ zhaofengli ];
+    maintainers = with lib.maintainers; [
+      stepbrobd
+      zhaofengli
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "colmena";
   };
