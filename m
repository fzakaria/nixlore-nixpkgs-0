From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.gearsystem: move build hook comment
Date: Tue, 30 Jun 2026 23:00:36 +0000
Message-ID: <537212.patch.1519486d926c@nixpkgs.nixlore.dev>
In-Reply-To: <537212@nixpkgs.nixlore.dev>
References: <537212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537212/commits/1519486d926c88c97ed29f79b296c581836877d0
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearsystem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
index 2ab637d46251..be372173d161 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
@@ -21,8 +21,8 @@ mkLibretroCore {
 
   extraNativeBuildInputs = [ gitMinimal ];
 
+  # The libretro Makefile writes object files outside sourceRoot.
   postPatch = ''
-    # The libretro Makefile writes object files outside sourceRoot.
     chmod -R u+w ../../src ../shared/dependencies
   '';
 
