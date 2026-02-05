From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphest: 1.8.2-unstable-2026-01-21 -> 1.8.2
Date: Thu, 05 Feb 2026 01:50:30 +0000
Message-ID: <487101.patch.13ad69ffe110@nixpkgs.nixlore.dev>
In-Reply-To: <487101@nixpkgs.nixlore.dev>
References: <487101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487101/commits/13ad69ffe110c410ee4ef37f97a65439dcb7f755
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
index 2c6093b385d2..a168c21188ba 100644
--- a/pkgs/by-name/gr/graphest/package.nix
+++ b/pkgs/by-name/gr/graphest/package.nix
@@ -24,7 +24,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphest";
   # 1.8.2 cannot build due to https://github.com/NixOS/nixpkgs/issues/483500
-  version = "1.8.2-unstable-2026-01-21";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "unageek";
