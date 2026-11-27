From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wizer: remove unused top-level args
Date: Fri, 27 Nov 2026 15:30:58 +0000
Message-ID: <594227.patch.47d78c2b69ad@nixpkgs.nixlore.dev>
In-Reply-To: <594227@nixpkgs.nixlore.dev>
References: <594227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594227/commits/47d78c2b69ad88ce18a624d0927873c8ef375bb8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wizer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
index 6259e78556a3..3dbfca121558 100644
--- a/pkgs/by-name/wi/wizer/package.nix
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   pkg-config,
   zstd,
-  testers,
-  wizer,
   writableTmpDirAsHomeHook,
 }:
 
