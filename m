From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat-utils: 1.9 -> 1.10
Date: Wed, 24 Sep 2025 11:56:59 +0000
Message-ID: <445772.patch.8e00ccc5416e@nixpkgs.nixlore.dev>
In-Reply-To: <445772@nixpkgs.nixlore.dev>
References: <445772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445772/commits/8e00ccc5416ea4119ae275966594d447be075290
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashcat-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat-utils/package.nix b/pkgs/by-name/ha/hashcat-utils/package.nix
index 826792c26ecb..dc717c51b7b3 100644
--- a/pkgs/by-name/ha/hashcat-utils/package.nix
+++ b/pkgs/by-name/ha/hashcat-utils/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hashcat-utils";
-  version = "1.9";
+  version = "1.10";
 
   src = fetchFromGitHub {
     owner = "hashcat";
     repo = "hashcat-utils";
     rev = "v${version}";
-    sha256 = "0wgc6wv7i6cs95rgzzx3zqm14xxbjyajvcqylz8w97d8kk4x4wjr";
+    sha256 = "sha256-S2aRNTJMQO/YXdCHexKQ+gZnZp2vGvsvhD5O7t3tfhw=";
   };
 
   sourceRoot = "${src.name}/src";
