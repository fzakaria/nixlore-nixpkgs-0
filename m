From: "M. Baeten" <mbaeten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: drop mbaeten
Date: Tue, 23 Dec 2025 18:07:04 +0000
Message-ID: <473635.patch.1451395b529d@nixpkgs.nixlore.dev>
In-Reply-To: <473635@nixpkgs.nixlore.dev>
References: <473635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473635/commits/1451395b529d3be9f098c4a333eb1926a0c10de8
X-GitHub-Login: mbaeten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pragha/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index d388c8e7bada..eeeb9f4b0704 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pragha";
     homepage = "https://pragha-music-player.github.io/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
