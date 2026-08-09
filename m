From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mindustry: remove chkno from maintainers
Date: Sun, 09 Aug 2026 15:30:40 +0000
Message-ID: <550830.patch.1bdb71aa3e2e@nixpkgs.nixlore.dev>
In-Reply-To: <550830@nixpkgs.nixlore.dev>
References: <550830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550830/commits/1bdb71aa3e2ef41cd5f65224ba56de530f8b23b5
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 4de711216c10..cc2cc31372a3 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -257,7 +257,6 @@ stdenv.mkDerivation {
     ];
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      chkno
       fgaz
       thekostins
       indium114
