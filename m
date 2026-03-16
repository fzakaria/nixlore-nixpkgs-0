From: "Ryan Braley" <email@ryanbraley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update build-engine.nix
Date: Mon, 16 Mar 2026 04:19:05 +0000
Message-ID: <500294.patch.8e8c7062324a@nixpkgs.nixlore.dev>
In-Reply-To: <500294@nixpkgs.nixlore.dev>
References: <500294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500294/commits/8e8c7062324ae00bc19de88737cb4dca08464177
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/build-engine.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index fcb85b66e4c4..c18486a52857 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -100,7 +100,10 @@ buildDotnetModule {
     homepage = "https://www.openra.net/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.mdarocha ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [ 
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "openra-ra";
   };
 }
