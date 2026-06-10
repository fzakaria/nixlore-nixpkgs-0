From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdotool: add nick-linux to maintainers
Date: Wed, 10 Jun 2026 03:02:36 +0000
Message-ID: <530193.patch.290b66f8b58d@nixpkgs.nixlore.dev>
In-Reply-To: <530193@nixpkgs.nixlore.dev>
References: <530193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530193/commits/290b66f8b58d3d488fd86f9bd651c7c8156e771e
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdotool/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 818556389ec1..c6ea06682876 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -48,7 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.semicomplete.com/projects/xdotool/";
     description = "Fake keyboard/mouse input, window management, and more";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     platforms = with lib.platforms; linux;
     mainProgram = "xdotool";
   };
