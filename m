From: "Jay Turner" <jaynicholasturner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitkraken: add TurnrDev to maintainers
Date: Sat, 09 May 2026 09:11:20 +0000
Message-ID: <518332.patch.5b98244e9203@nixpkgs.nixlore.dev>
In-Reply-To: <518332@nixpkgs.nixlore.dev>
References: <518332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518332/commits/5b98244e9203a16ecef70ec4ff39f86e1acf877c
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index db7bd6b68f50..e52f42f0902d 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -88,6 +88,7 @@ let
     maintainers = with lib.maintainers; [
       nicolas-goudry
       Rishik-Y
+      TurnrDev
     ];
     mainProgram = "gitkraken";
   };
