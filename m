From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stats: add kinnrai to maintainer
Date: Mon, 06 Jul 2026 17:44:15 +0000
Message-ID: <539025.patch.0fa5cf35d656@nixpkgs.nixlore.dev>
In-Reply-To: <539025@nixpkgs.nixlore.dev>
References: <539025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539025/commits/0fa5cf35d656c986047e100085dcd828adec42b3
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 0825a624f088..130053230bab 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -350,6 +350,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       FlameFlag
       emilytrau
+      kinnrai
     ];
     platforms = lib.platforms.darwin;
   };
