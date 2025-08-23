From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volctl: 0.9.4 -> 0.9.5
Date: Sat, 23 Aug 2025 03:59:31 +0000
Message-ID: <436072.patch.8b685fbee018@nixpkgs.nixlore.dev>
In-Reply-To: <436072@nixpkgs.nixlore.dev>
References: <436072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436072/commits/8b685fbee0188bbae688925804678a82f391552d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/volctl/package.nix b/pkgs/by-name/vo/volctl/package.nix
index 57c79d878676..a1578720bd0d 100644
--- a/pkgs/by-name/vo/volctl/package.nix
+++ b/pkgs/by-name/vo/volctl/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "volctl";
-  version = "0.9.4";
+  version = "0.9.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "buzz";
     repo = "volctl";
     rev = "v${version}";
-    sha256 = "sha256-jzS97KV17wKeBI6deKE4rEj5lvqC38fq1JGundHn2So=";
+    sha256 = "sha256-zL1m/DeSOrNkjt9B+8pdy2jUgjSp7tt81UpAueGsIwQ=";
   };
 
   postPatch = ''
