From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nullfsvfs: 0.26 -> 0.27
Date: Mon, 29 Jun 2026 07:56:48 +0000
Message-ID: <536568.patch.a606acae5aeb@nixpkgs.nixlore.dev>
In-Reply-To: <536568@nixpkgs.nixlore.dev>
References: <536568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536568/commits/a606acae5aebb1f236a9becb48bd1ed535ccacbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nullfsvfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nullfsvfs/default.nix b/pkgs/os-specific/linux/nullfsvfs/default.nix
index ee9b4ab0ab0e..88306fb55356 100644
--- a/pkgs/os-specific/linux/nullfsvfs/default.nix
+++ b/pkgs/os-specific/linux/nullfsvfs/default.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "nullfsvfs";
-  version = "0.26";
+  version = "0.27";
 
   src = fetchFromGitHub {
     owner = "abbbi";
     repo = "nullfsvfs";
     rev = "v${version}";
-    sha256 = "sha256-gEvkl8IKekuiQjY+TVaC72vJ310k2A/kXfR5mxdvPpc=";
+    sha256 = "sha256-BvixSZN9GqFS4llaiKHfkLb21+qG74YtyNb8bUP0jdU=";
   };
 
   hardeningDisable = [ "pic" ];
