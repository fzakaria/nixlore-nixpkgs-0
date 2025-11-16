From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.dddvb: 0.9.40 -> 0.9.40a
Date: Sun, 16 Nov 2025 20:19:58 +0000
Message-ID: <462358.patch.4e2f710de295@nixpkgs.nixlore.dev>
In-Reply-To: <462358@nixpkgs.nixlore.dev>
References: <462358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462358/commits/4e2f710de2953561b0ef8c9db4346b6b43cc39be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dddvb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/dddvb/default.nix b/pkgs/os-specific/linux/dddvb/default.nix
index 54d9ef2d74d5..528abac6c980 100644
--- a/pkgs/os-specific/linux/dddvb/default.nix
+++ b/pkgs/os-specific/linux/dddvb/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dddvb";
-  version = "0.9.40";
+  version = "0.9.40a";
 
   src = fetchFromGitHub {
     owner = "DigitalDevices";
     repo = "dddvb";
     tag = finalAttrs.version;
-    hash = "sha256-6FDvgmZ6KHydy5CfrI/nHhKAJeG1HQ/aRUojFDSEzQY=";
+    hash = "sha256-HsTkOYNKxlJ0NaMO/o0irVDBWP8i7Z5Rm1FBflGbRCo=";
   };
 
   postPatch = ''
