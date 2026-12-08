From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpd-discord-rpc: add jakestanger to maintainers
Date: Tue, 08 Dec 2026 15:58:36 +0000
Message-ID: <599421.patch.7e7d5a753feb@nixpkgs.nixlore.dev>
In-Reply-To: <599421@nixpkgs.nixlore.dev>
References: <599421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599421/commits/7e7d5a753feb6e02c024d1f14323077219ee9242
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-discord-rpc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpd-discord-rpc/package.nix b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
index f8319f96755f..2093fd415f23 100644
--- a/pkgs/by-name/mp/mpd-discord-rpc/package.nix
+++ b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
@@ -32,7 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/JakeStanger/mpd-discord-rpc/";
     changelog = "https://github.com/JakeStanger/mpd-discord-rpc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fazzi ];
+    maintainers = with lib.maintainers; [
+      fazzi
+      jakestanger
+    ];
     mainProgram = "mpd-discord-rpc";
   };
 })
