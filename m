From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinput: add nick-linux to maintainers
Date: Wed, 10 Jun 2026 02:04:06 +0000
Message-ID: <530178.patch.81ec1027e049@nixpkgs.nixlore.dev>
In-Reply-To: <530178@nixpkgs.nixlore.dev>
References: <530178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530178/commits/81ec1027e049e5fecb90f9e9629478d28ef619da
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinput/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xinput/package.nix b/pkgs/by-name/xi/xinput/package.nix
index e382442bdd42..23fa1fc33e2f 100644
--- a/pkgs/by-name/xi/xinput/package.nix
+++ b/pkgs/by-name/xi/xinput/package.nix
@@ -55,7 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     mainProgram = "xinput";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     platforms = lib.platforms.unix;
   };
 })
