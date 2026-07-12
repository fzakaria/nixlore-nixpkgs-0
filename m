From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] flamp: drop obsolete `broken`
Date: Sun, 12 Jul 2026 22:01:54 +0000
Message-ID: <541220.patch.d1ceecd3de30@nixpkgs.nixlore.dev>
In-Reply-To: <541220@nixpkgs.nixlore.dev>
References: <541220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541220/commits/d1ceecd3de30c3db825adfbb5ba72d04b1333a21
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flamp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/flamp/package.nix b/pkgs/by-name/fl/flamp/package.nix
index 841a43c6a9f5..43a893f92198 100644
--- a/pkgs/by-name/fl/flamp/package.nix
+++ b/pkgs/by-name/fl/flamp/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ stteague ];
     platforms = lib.platforms.unix;
-    broken = stdenv.system == "x86_64-darwin";
     mainProgram = "flamp";
   };
 })
