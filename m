From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sm64coopdx: remove outdated comment
Date: Sun, 29 Nov 2026 21:40:57 +0000
Message-ID: <595241.patch.d79e2f26f076@nixpkgs.nixlore.dev>
In-Reply-To: <595241@nixpkgs.nixlore.dev>
References: <595241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595241/commits/d79e2f26f0769140915616ce84b0071110c82df3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 9241878cd5947e1104509a55d5bf5bbb28628b2d)
---
 pkgs/by-name/sm/sm64coopdx/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
index 52464a3ea7d5..6f8710930d35 100644
--- a/pkgs/by-name/sm/sm64coopdx/package.nix
+++ b/pkgs/by-name/sm/sm64coopdx/package.nix
@@ -37,7 +37,6 @@ let
       showRegionMessage = false;
     }).romPath;
 in
-# note: there is a generic builder in pkgs/games/sm64ex/generic.nix that is meant to help build sm64ex and its forks; however sm64coopdx has departed significantly enough in its build that it doesn't make sense to use that other than the baseRom derivation
 stdenv.mkDerivation (finalAttrs: {
   pname = "sm64coopdx";
   version = "1.5.1";
