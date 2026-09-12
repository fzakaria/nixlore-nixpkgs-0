From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] wusel: reformat with nixfmt-rfc-style
Date: Sat, 12 Sep 2026 04:36:01 +0000
Message-ID: <562467.patch.459557242ceb@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/459557242cebf49a7527572517883793b88de736
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wu/wusel/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
index b011eb43e097..75999a2da67a 100644
--- a/pkgs/by-name/wu/wusel/package.nix
+++ b/pkgs/by-name/wu/wusel/package.nix
@@ -128,7 +128,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       icon = "at.itbh.Wusel";
       exec = "wusel mount --account default";
       terminal = false;
-      categories = [ "Network" "Utility" ];
+      categories = [
+        "Network"
+        "Utility"
+      ];
     })
   ];
 
@@ -154,4 +157,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ ser ];
     mainProgram = "wusel";
   };
-})
\ No newline at end of file
+})
+
