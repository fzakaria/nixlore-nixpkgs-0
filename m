From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: fix icon install location
Date: Sat, 03 Jan 2026 05:00:21 +0000
Message-ID: <476506.patch.9430c8a370b7@nixpkgs.nixlore.dev>
In-Reply-To: <476506@nixpkgs.nixlore.dev>
References: <476506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476506/commits/9430c8a370b7a999db4ca95f8aad9d51160b452f
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltspice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
index 88440254f8b6..5bec10da633d 100644
--- a/pkgs/by-name/lt/ltspice/package.nix
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p $out
-    install -Dm644 ltspice.png $out/share/pixmaps/ltspice.png
+    install -Dm644 ltspice.png $out/share/icons/hicolor/256x256/apps/ltspice.png
 
     install -m755 -d $out/libexec/ltspice
     install -m755 *.exe $out/libexec/ltspice
