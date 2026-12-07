From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] uradvd: clear unused dependencies from its <pkg>.override interface
Date: Mon, 07 Dec 2026 02:00:16 +0000
Message-ID: <598551.patch.510f727e939d@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/510f727e939da5d9b810ef0741bfaca8d8db84a6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/uradvd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
index 36a83e7aa4d3..705567298d1a 100644
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -2,8 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitMinimal,
-  uradvd,
   versionCheckHook,
 }:
 
