From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] radicle-explorer: add radicle team as maintainer
Date: Tue, 24 Mar 2026 12:05:47 +0000
Message-ID: <503028.patch.ea0487d1ec5f@nixpkgs.nixlore.dev>
In-Reply-To: <503028@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028/commits/ea0487d1ec5f61c94bc0892834a6395e3175b5f4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-explorer/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index 3a268662b20a..f11e26d9af52 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -111,11 +111,8 @@ lib.fix (
         homepage = "https://radicle.xyz";
         license = lib.licenses.gpl3;
 
-        maintainers = with lib.maintainers; [
-          tazjin
-          lorenzleutgeb
-          defelo
-        ];
+        teams = [ lib.teams.radicle ];
+        maintainers = with lib.maintainers; [ tazjin ];
       };
     }
   )
