From: "Jay Turner" <jay@turnr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: remove TurnrDev as maintainer
Date: Fri, 23 Oct 2026 13:05:26 +0000
Message-ID: <577852.patch.fc5cd5127f95@nixpkgs.nixlore.dev>
In-Reply-To: <577852@nixpkgs.nixlore.dev>
References: <577852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577852/commits/fc5cd5127f9524f81e2f32679129c66e119a6c78
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 1c3eb5b898c6..2bd5a0732278 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -83,7 +83,6 @@ let
     maintainers = with lib.maintainers; [
       nicolas-goudry
       Rishik-Y
-      TurnrDev
     ];
     mainProgram = "gitkraken";
   };
