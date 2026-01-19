From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: add mainProgram
Date: Mon, 19 Jan 2026 09:31:04 +0000
Message-ID: <481584.patch.abca87b77ff7@nixpkgs.nixlore.dev>
In-Reply-To: <481584@nixpkgs.nixlore.dev>
References: <481584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481584/commits/abca87b77ff7564032ea2cf39b7ec6cd3bf3c54c
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openloco/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
index f6eea70832b1..e64c6f6aa978 100644
--- a/pkgs/games/openloco/default.nix
+++ b/pkgs/games/openloco/default.nix
@@ -78,5 +78,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ icewind1991 ];
+    mainProgram = "OpenLoco";
   };
 }
