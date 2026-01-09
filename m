From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] radicle-explorer: add defelo as maintainer
Date: Fri, 09 Jan 2026 10:05:53 +0000
Message-ID: <478349.patch.489650d88924@nixpkgs.nixlore.dev>
In-Reply-To: <478349@nixpkgs.nixlore.dev>
References: <478349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478349/commits/489650d8892441c3c96f7a396c752961ef19631a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4cbc4ab9c8f16c608cd6582737712012d90a4b62)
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
