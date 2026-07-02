From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfdg: 3.4.2 -> 3.4.3
Date: Thu, 02 Jul 2026 12:38:16 +0000
Message-ID: <537786.patch.2e0fd7353d79@nixpkgs.nixlore.dev>
In-Reply-To: <537786@nixpkgs.nixlore.dev>
References: <537786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537786/commits/2e0fd7353d794b8ed30252bac7f8ae8b62fba832
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfdg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfdg/package.nix b/pkgs/by-name/cf/cfdg/package.nix
index 461678ec5bae..f2eaa34b1c0a 100644
--- a/pkgs/by-name/cf/cfdg/package.nix
+++ b/pkgs/by-name/cf/cfdg/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation rec {
   pname = "cfdg";
-  version = "3.4.2";
+  version = "3.4.3";
   src = fetchFromGitHub {
     owner = "MtnViewJohn";
     repo = "context-free";
     rev = "Version${version}";
-    sha256 = "sha256-PtkvhX5PIeN/5UDpAaVwBwfp8ykjsjfH+8iGdbNQOfI=";
+    sha256 = "sha256-a/HmB2AkhcibCxzHfiNjnUiYmz5hrfZVs7aZZu5IBIw=";
   };
 
   nativeBuildInputs = [
