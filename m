From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/93] anki-bin: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:54 +0000
Message-ID: <516961.patch.8e0016e84123@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/8e0016e84123002a67547062409e551c123227cc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
index 8850e149e682..92419b68a523 100644
--- a/pkgs/by-name/an/anki-bin/package.nix
+++ b/pkgs/by-name/an/anki-bin/package.nix
@@ -105,7 +105,7 @@ let
       '';
 
       extraInstallCommands = ''
-        ln -s ${pname} $out/bin/anki
+        ln -s anki-bin $out/bin/anki
 
         mkdir -p $out/share
         cp -R ${unpacked}/share/applications \
