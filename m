From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: 20261019 -> 20261124
Date: Wed, 25 Nov 2026 06:10:34 +0000
Message-ID: <592846.patch.958f219ab16a@nixpkgs.nixlore.dev>
In-Reply-To: <592846@nixpkgs.nixlore.dev>
References: <592846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592846/commits/958f219ab16adffffeb31dc4e6b90cba746c54ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kernel-firmware/linux-firmware/-/compare/20261019...20261124
(cherry picked from commit 5207f19ad6a6d495eaab102170db9ec07f393199)
---
 pkgs/by-name/li/linux-firmware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index c158a737b16d..8289218c30cc 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20261019";
+  version = "20261124";
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
     tag = version;
-    hash = "sha256-0LreLm2Syct6IHCZpE9uJorhl1H3l3fBEMZR/Cy1AVI=";
+    hash = "sha256-7iWet8RejUgm9L2oiZkUiWoW7NvtKZ+fBaVDFgGLcnM=";
   };
 
   postUnpack = ''
