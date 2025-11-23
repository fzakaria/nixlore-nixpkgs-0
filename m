From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libite: 2.6.1 -> 2.6.2
Date: Sun, 23 Nov 2025 01:42:28 +0000
Message-ID: <464155.patch.1a886a9fbf17@nixpkgs.nixlore.dev>
In-Reply-To: <464155@nixpkgs.nixlore.dev>
References: <464155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464155/commits/1a886a9fbf17c9e48a9ee72d6205678d4a651ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libite/package.nix b/pkgs/by-name/li/libite/package.nix
index 74dffc4d6450..540d2254c1a4 100644
--- a/pkgs/by-name/li/libite/package.nix
+++ b/pkgs/by-name/li/libite/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libite";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "libite";
     rev = "v${version}";
-    sha256 = "sha256-q1NoHSiPmFPwkTJqg3L5fEBXF/JjRWvA9e4d532ILE8=";
+    sha256 = "sha256-hm3cd7UnskfwEvcMRGHei8KLt0k+WlCzB1LMnZdYo+g=";
   };
 
   nativeBuildInputs = [
