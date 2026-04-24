From: "VarNepvius" <14352929+VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oxygenfonts: add maintainer VarNepvius
Date: Fri, 24 Apr 2026 01:49:21 +0000
Message-ID: <512963.patch.fc0ca5c24a29@nixpkgs.nixlore.dev>
In-Reply-To: <512963@nixpkgs.nixlore.dev>
References: <512963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963/commits/fc0ca5c24a297dbeed8ddea03b18a9b5752807dc
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxygenfonts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ox/oxygenfonts/package.nix b/pkgs/by-name/ox/oxygenfonts/package.nix
index 78a3613c3fd3..62b0e2299b62 100644
--- a/pkgs/by-name/ox/oxygenfonts/package.nix
+++ b/pkgs/by-name/ox/oxygenfonts/package.nix
@@ -53,6 +53,7 @@ stdenvNoCC.mkDerivation {
 
     homepage = "https://github.com/vernnobile/oxygenFont";
     license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ VarNepvius ];
     platforms = lib.platforms.all;
   };
 }
