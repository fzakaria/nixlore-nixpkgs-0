From: "Shun Ueda" <me@shu.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-pass: add shunueda as maintainer
Date: Thu, 18 Dec 2025 13:41:37 +0000
Message-ID: <472021.patch.ba3605f4eb3a@nixpkgs.nixlore.dev>
In-Reply-To: <472021@nixpkgs.nixlore.dev>
References: <472021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472021/commits/ba3605f4eb3a323786d52ecb08006b73a59e054a
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index c263fab3a324..7975883e099e 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -60,6 +60,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       luftmensch-luftmensch
       massimogengarelli
       sebtm
+      shunueda
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
