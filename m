From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] mdctags: fix version date
Date: Fri, 07 Aug 2026 01:27:31 +0000
Message-ID: <550063.patch.8ce39f4071ab@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/8ce39f4071ab420c4bb816d0968e2d8cc1edd7c9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wsdjeg/mdctags.rs/commit/0ed9736ea0c77e6ff5b560dda46f5ed0a983ed82 was made at 2020-07-11
---
 pkgs/by-name/md/mdctags/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdctags/package.nix b/pkgs/by-name/md/mdctags/package.nix
index 390e2996cb78..b18c0e67e74a 100644
--- a/pkgs/by-name/md/mdctags/package.nix
+++ b/pkgs/by-name/md/mdctags/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "mdctags";
-  version = "unstable-2020-06-11"; # v0.1.0 does not build with our rust version
+  version = "unstable-2020-07-11"; # v0.1.0 does not build with our rust version
 
   src = fetchFromGitHub {
     owner = "wsdjeg";
