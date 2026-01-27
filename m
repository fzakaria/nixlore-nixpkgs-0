From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hisat2: 2.2.1 -> 2.2.2
Date: Tue, 27 Jan 2026 21:54:25 +0000
Message-ID: <484527.patch.f00efdacefce@nixpkgs.nixlore.dev>
In-Reply-To: <484527@nixpkgs.nixlore.dev>
References: <484527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484527/commits/f00efdacefce4d92c108801cc3ae65d69bd496e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hisat2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hisat2/package.nix b/pkgs/by-name/hi/hisat2/package.nix
index c8d98a4ea45c..6b392319ad2f 100644
--- a/pkgs/by-name/hi/hisat2/package.nix
+++ b/pkgs/by-name/hi/hisat2/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hisat2";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "DaehwanKimLab";
     repo = "hisat2";
     rev = "v${version}";
-    sha256 = "0lmzdhzjkvxw7n5w40pbv5fgzd4cz0f9pxczswn3d4cr0k10k754";
+    sha256 = "sha256-Ub7Oe363bU+R1xGiWVDkbXGV0PWJ5x2D9de+jTJSwOA=";
   };
 
   nativeBuildInputs = [
