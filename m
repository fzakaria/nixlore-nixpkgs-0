From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.jollycv: move build hook comment
Date: Tue, 30 Jun 2026 23:20:55 +0000
Message-ID: <537221.patch.8ea10bd28166@nixpkgs.nixlore.dev>
In-Reply-To: <537221@nixpkgs.nixlore.dev>
References: <537221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537221/commits/8ea10bd28166eabdbc529a0c9068c73f3e5ef63b
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/jollycv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/jollycv.nix b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
index 02fe4f7dee60..54447e1e5eac 100644
--- a/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
@@ -20,8 +20,8 @@ mkLibretroCore {
 
   extraNativeBuildInputs = [ gitMinimal ];
 
+  # The libretro Makefile writes object files outside sourceRoot.
   postPatch = ''
-    # The libretro Makefile writes object files outside sourceRoot.
     chmod -R u+w ../deps ../src
   '';
 
