From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: set Crystal 1_21 as default
Date: Sat, 17 Oct 2026 22:47:06 +0000
Message-ID: <575429.patch.82f1c6c3e196@nixpkgs.nixlore.dev>
In-Reply-To: <575429@nixpkgs.nixlore.dev>
References: <575429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575429/commits/82f1c6c3e196c64d04ebc7c611580486ae318d2f
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 3fb917cb20d7..505eb10cb191 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -366,5 +366,5 @@ rec {
     doCheck = false;
   };
 
-  crystal = crystal_1_20;
+  crystal = crystal_1_21;
 }
