From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] radicle-explorer: add defelo as maintainer
Date: Sun, 04 Jan 2026 13:09:33 +0000
Message-ID: <476850.patch.4cbc4ab9c8f1@nixpkgs.nixlore.dev>
In-Reply-To: <476850@nixpkgs.nixlore.dev>
References: <476850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476850/commits/4cbc4ab9c8f16c608cd6582737712012d90a4b62
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-explorer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index 3976622b6d68..908549bc7d56 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -114,6 +114,7 @@ lib.fix (
         maintainers = with lib.maintainers; [
           tazjin
           lorenzleutgeb
+          defelo
         ];
       };
     }
