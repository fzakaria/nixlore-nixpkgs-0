From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] liborcus: 0.19.2 -> 0.21.0
Date: Sat, 21 Mar 2026 22:14:01 +0000
Message-ID: <502046.patch.53666bd0ea87@nixpkgs.nixlore.dev>
In-Reply-To: <502046@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046/commits/53666bd0ea875efc8fcd1ff4d03983c10ede6fa8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborcus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liborcus/package.nix b/pkgs/by-name/li/liborcus/package.nix
index a91620301b8a..acb3f9636eb6 100644
--- a/pkgs/by-name/li/liborcus/package.nix
+++ b/pkgs/by-name/li/liborcus/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liborcus";
-  version = "0.19.2";
+  version = "0.21.0";
 
   src = fetchFromGitLab {
     owner = "orcus";
     repo = "orcus";
     rev = finalAttrs.version;
-    hash = "sha256-+9C52H99c/kL5DEIoXV+WcLnTftRbicRLQN/FdIXBw8=";
+    hash = "sha256-vR/TtfUOa2Fmc4APfqG+Xu+mTAILGV+/JJnnmNHNJdQ=";
   };
 
   nativeBuildInputs = [
