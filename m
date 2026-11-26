From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-vpn-cli: 1.1.0 -> 1.1.1
Date: Thu, 26 Nov 2026 21:08:13 +0000
Message-ID: <593847.patch.61464d132d58@nixpkgs.nixlore.dev>
In-Reply-To: <593847@nixpkgs.nixlore.dev>
References: <593847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593847/commits/61464d132d586c132d3cad2db32ded04dfb71b8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn-cli/package.nix b/pkgs/by-name/pr/proton-vpn-cli/package.nix
index 7977b33191fd..fa7463b43a6a 100644
--- a/pkgs/by-name/pr/proton-vpn-cli/package.nix
+++ b/pkgs/by-name/pr/proton-vpn-cli/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn-cli";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IUik3aLv1zuN72/Uc78NbChNHfIkbPky0Rr3i+Acz3w=";
+    hash = "sha256-XJjXxpTI7UMf0rSfGbK+YzNyhnvxUL/UVeKwY+I5RgQ=";
   };
 
   nativeBuildInputs = [
