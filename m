From: "N4CH72HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index-unwrapped: add meta.mainProgram
Date: Sun, 11 Jan 2026 01:58:21 +0000
Message-ID: <478902.patch.88926206db84@nixpkgs.nixlore.dev>
In-Reply-To: <478902@nixpkgs.nixlore.dev>
References: <478902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478902/commits/88926206db842bd54fda872b8221d0729e2496b2
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-index-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
index b0d3b6eb9163..69e4a781a6d1 100644
--- a/pkgs/by-name/ni/nix-index-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
@@ -46,5 +46,6 @@ rustPlatform.buildRustPackage rec {
       bennofs
       ncfavier
     ];
+    mainProgram = "nix-index";
   };
 }
