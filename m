From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] yams: use buildPythonApplication
Date: Sun, 12 Jul 2026 05:55:31 +0000
Message-ID: <540960.patch.9c922bf55afc@nixpkgs.nixlore.dev>
In-Reply-To: <540960@nixpkgs.nixlore.dev>
References: <540960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540960/commits/9c922bf55afcbdfd442244989a9464f9be5314cd
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yams/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index 365e6a195c3b..af16d7923028 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   pname = "yams";
   # nixpkgs-update: no auto update
   version = "0.7.3";
