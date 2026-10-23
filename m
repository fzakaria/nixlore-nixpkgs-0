From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libargs: 6.6.0 -> 6.6.1
Date: Fri, 23 Oct 2026 20:24:31 +0000
Message-ID: <578030.patch.bace3788fe43@nixpkgs.nixlore.dev>
In-Reply-To: <578030@nixpkgs.nixlore.dev>
References: <578030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578030/commits/bace3788fe43af8488d100c19b8a140b93470d64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libargs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libargs/package.nix b/pkgs/by-name/li/libargs/package.nix
index ddafc1b5b1a3..2abbdb726fa8 100644
--- a/pkgs/by-name/li/libargs/package.nix
+++ b/pkgs/by-name/li/libargs/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "args";
-  version = "6.6.0";
+  version = "6.6.1";
 
   src = fetchFromGitHub {
     owner = "Taywee";
     repo = "args";
     rev = finalAttrs.version;
-    sha256 = "sha256-S5FaAtPY/mXsQ8aYsluxwwYZ1CK20/DRew3ltRkm2z8=";
+    sha256 = "sha256-bBW4ElztuMgtgeYF3VfEBA1Lgn+c2LYyjPFAMqDJWWw=";
   };
 
   nativeBuildInputs = [ cmake ];
