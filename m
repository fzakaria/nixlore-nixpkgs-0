From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: remove self from maintainers
Date: Mon, 24 Nov 2025 23:37:11 +0000
Message-ID: <464746.patch.fda4033de254@nixpkgs.nixlore.dev>
In-Reply-To: <464746@nixpkgs.nixlore.dev>
References: <464746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464746/commits/fda4033de254eedffc72d8764c2071ec5e754f7d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xplr/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xp/xplr/package.nix b/pkgs/by-name/xp/xplr/package.nix
index 927620f41df4..3b1a01107264 100644
--- a/pkgs/by-name/xp/xplr/package.nix
+++ b/pkgs/by-name/xp/xplr/package.nix
@@ -50,7 +50,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       sayanarijit
       suryasr007
-      pyrox0
       mimame
     ];
   };
