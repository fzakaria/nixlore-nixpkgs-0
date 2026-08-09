From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mindustry: remove thekostins from maintainers
Date: Sun, 09 Aug 2026 15:30:41 +0000
Message-ID: <550830.patch.79e035da49f1@nixpkgs.nixlore.dev>
In-Reply-To: <550830@nixpkgs.nixlore.dev>
References: <550830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550830/commits/79e035da49f1a69ac9d547658241b1592fec73ae
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index cc2cc31372a3..3c2465d98eed 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -258,7 +258,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       fgaz
-      thekostins
       indium114
     ];
     platforms = lib.platforms.all;
