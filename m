From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] crystal: 1.20.x -> 1.21.x
Date: Sun, 18 Oct 2026 02:19:07 +0000
Message-ID: <575465.patch.7f638ba62379@nixpkgs.nixlore.dev>
In-Reply-To: <575465@nixpkgs.nixlore.dev>
References: <575465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575465/commits/7f638ba623796cf315a28b4281815d27ee7f6955
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index e4b057e9e524..05a29b64e4ad 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -366,5 +366,5 @@ rec {
     doCheck = false;
   };
 
-  crystal = crystal_1_20;
+  crystal = crystal_1_21;
 }
