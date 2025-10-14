From: "netcrns" <crns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mudlet: mark darwin as broken
Date: Tue, 14 Oct 2025 03:26:20 +0000
Message-ID: <451846.patch.d8f52244e2dc@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846/commits/d8f52244e2dc4dac246a9b27812b671e8774580d
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index aca5db7c4707..f8638aaff306 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -176,6 +176,7 @@ stdenv.mkDerivation rec {
       felixalbrigtsen
     ];
     platforms = platforms.linux ++ platforms.darwin;
+    broken = stdenv.hostPlatform.isDarwin;
     license = licenses.gpl2Plus;
     mainProgram = "mudlet";
   };
