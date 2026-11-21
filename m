From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-scripts: add license
Date: Sat, 21 Nov 2026 20:41:56 +0000
Message-ID: <591460.patch.46770fa0eb70@nixpkgs.nixlore.dev>
In-Reply-To: <591460@nixpkgs.nixlore.dev>
References: <591460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591460/commits/46770fa0eb70177c0b8aa6267f704bd61a341238
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-prefetch-scripts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 2c5e13b0bb1c..979552321d2d 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -50,6 +50,7 @@ let
         description = "Script used to obtain source hashes for fetch${tool}";
         maintainers = with lib.maintainers; [ bennofs ];
         platforms = lib.platforms.unix;
+        license = lib.licenses.mit;
         mainProgram = "nix-prefetch-${tool}";
       };
     };
