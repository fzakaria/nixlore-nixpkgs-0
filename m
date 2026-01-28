From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] direwolf-unstable: fix incorrect default gpsd support
Date: Wed, 28 Jan 2026 21:10:45 +0000
Message-ID: <484861.patch.450fc242c38d@nixpkgs.nixlore.dev>
In-Reply-To: <484861@nixpkgs.nixlore.dev>
References: <484861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484861/commits/450fc242c38dd31c6e1f79871f46b8547ea7bffd
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index a16fd9c53f1c..8f50631742e4 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -4,7 +4,7 @@
   direwolf,
   nix-update-script,
   hamlibSupport ? true,
-  gpsdSupport ? true,
+  gpsdSupport ? false,
   extraScripts ? false,
 }:
 
