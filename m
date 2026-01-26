From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hash-slinger: 3.4 -> 3.6
Date: Mon, 26 Jan 2026 20:17:46 +0000
Message-ID: <484136.patch.4b5e3acd4b21@nixpkgs.nixlore.dev>
In-Reply-To: <484136@nixpkgs.nixlore.dev>
References: <484136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484136/commits/4b5e3acd4b21c15b880e2b553afbb2ec2d835ab8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hash-slinger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hash-slinger/package.nix b/pkgs/by-name/ha/hash-slinger/package.nix
index 2e3f6c89130b..aaa4f214e2c6 100644
--- a/pkgs/by-name/ha/hash-slinger/package.nix
+++ b/pkgs/by-name/ha/hash-slinger/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hash-slinger";
-  version = "3.4";
+  version = "3.6";
 
   src = fetchFromGitHub {
     owner = "letoams";
     repo = "hash-slinger";
     rev = version;
-    sha256 = "sha256-IN+jo2EuGx+3bnANKz+d/3opFBUCSmkBS/sCU3lT7Zs=";
+    sha256 = "sha256-y8uOyZlfNcCH9wHVPUZo3cBIzAP7vP78ZCMiKo7rM5g=";
   };
 
   pythonPath = with python3.pkgs; [
