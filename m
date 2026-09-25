From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] getopt: adopt
Date: Fri, 25 Sep 2026 18:06:24 +0000
Message-ID: <566920.patch.b02cf9c0a8ca@nixpkgs.nixlore.dev>
In-Reply-To: <566920@nixpkgs.nixlore.dev>
References: <566920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566920/commits/b02cf9c0a8ca9586b689ff0f6bf9096bd47b4cde
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 993aec459e53999b2c5faddef615cf854e21f131)
---
 pkgs/by-name/ge/getopt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
index 27014776c148..c2e3e563860e 100644
--- a/pkgs/by-name/ge/getopt/package.nix
+++ b/pkgs/by-name/ge/getopt/package.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://frodo.looijaard.name/project/getopt";
     description = "Parses command-line arguments from shell scripts";
     mainProgram = "getopt";
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
