From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svt-av1-psyex: add ccicnce113424 as a maintainer
Date: Sat, 10 Jan 2026 04:08:39 +0000
Message-ID: <478629.patch.bf28018005c0@nixpkgs.nixlore.dev>
In-Reply-To: <478629@nixpkgs.nixlore.dev>
References: <478629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478629/commits/bf28018005c0e7b5e036b0feca588c5952faa6da
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psyex/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/svt-av1-psyex/package.nix b/pkgs/by-name/sv/svt-av1-psyex/package.nix
index 3413c143ceaf..ebfb5017611b 100644
--- a/pkgs/by-name/sv/svt-av1-psyex/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psyex/package.nix
@@ -68,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
     ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ johnrtitor ];
+    maintainers = with lib.maintainers; [
+      johnrtitor
+      ccicnce113424
+    ];
     mainProgram = "SvtAv1EncApp";
   };
 })
