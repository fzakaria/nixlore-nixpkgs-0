From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _3cpio: remove unused function args
Date: Thu, 26 Nov 2026 14:52:59 +0000
Message-ID: <593671.patch.3f8f69f73e4f@nixpkgs.nixlore.dev>
In-Reply-To: <593671@nixpkgs.nixlore.dev>
References: <593671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593671/commits/3f8f69f73e4fc6a0d7060143acc58951b1dac91e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3cpio/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
index c190ef820bd3..9d86c906a138 100644
--- a/pkgs/by-name/_3/_3cpio/package.nix
+++ b/pkgs/by-name/_3/_3cpio/package.nix
@@ -1,8 +1,6 @@
 {
   fetchFromGitHub,
   lib,
-  lz4,
-  lzop,
   nix-update-script,
   rustPlatform,
   stdenv,
