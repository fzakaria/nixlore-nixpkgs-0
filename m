From: "Chenglun Hu" <chenglunhu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2n: 3.0 -> 3.1.1
Date: Tue, 26 May 2026 05:27:13 +0000
Message-ID: <524317.patch.9ab920c45fb5@nixpkgs.nixlore.dev>
In-Reply-To: <524317@nixpkgs.nixlore.dev>
References: <524317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524317/commits/9ab920c45fb50166e22d80a5cfe67d578d145ff5
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2n/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/n2/n2n/package.nix b/pkgs/by-name/n2/n2n/package.nix
index 5e5ffccc2ec8..0422c2b39c4c 100644
--- a/pkgs/by-name/n2/n2n/package.nix
+++ b/pkgs/by-name/n2/n2n/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n2n";
-  version = "3.0";
+  version = "3.1.1";
   # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "n2n";
     rev = finalAttrs.version;
-    hash = "sha256-OXmcc6r+fTHs/tDNF3akSsynB/bVRKB6Fl5oYxmu+E0=";
+    hash = "sha256-/Yb6L6Pt2vR7fzVS1QS9Z46yaR26fqE7LPrAEHl5sbw=";
   };
 
   nativeBuildInputs = [
