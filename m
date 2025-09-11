From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracexec: 0.13.0-unstable-2025-09-07 -> 0.13.1
Date: Thu, 11 Sep 2025 10:57:52 +0000
Message-ID: <442012.patch.44108333bfcd@nixpkgs.nixlore.dev>
In-Reply-To: <442012@nixpkgs.nixlore.dev>
References: <442012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442012/commits/44108333bfcd01c0d0d083b5ba0905ba81821c2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracexec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
index ed2a1ecdc951..27e43929963f 100644
--- a/pkgs/by-name/tr/tracexec/package.nix
+++ b/pkgs/by-name/tr/tracexec/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tracexec";
-  version = "0.13.0-unstable-2025-09-07";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "kxxt";
