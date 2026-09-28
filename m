From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wootility: add FlorianFranzen as maintainer
Date: Mon, 28 Sep 2026 17:07:33 +0000
Message-ID: <567947.patch.e47f79574925@nixpkgs.nixlore.dev>
In-Reply-To: <567947@nixpkgs.nixlore.dev>
References: <567947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567947/commits/e47f79574925df9550110abafab8ebec1cddafbe
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wootility/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 8a97ea973d69..5a25cf0d9445 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -52,6 +52,7 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [
       sodiboo
       returntoreality
+      FlorianFranzen
     ];
     mainProgram = "wootility";
   };
