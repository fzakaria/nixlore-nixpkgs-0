From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: remove unused argument
Date: Sat, 07 Feb 2026 02:57:18 +0000
Message-ID: <487824.patch.afa98a746b32@nixpkgs.nixlore.dev>
In-Reply-To: <487824@nixpkgs.nixlore.dev>
References: <487824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487824/commits/afa98a746b3265766ee1d8028b66dd4e13aba16f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index a2d22847df2f..5cf447e37a0d 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -2,7 +2,6 @@
   config,
   lib,
   stdenvNoCC,
-  writeText,
   git,
   git-lfs,
   cacert,
