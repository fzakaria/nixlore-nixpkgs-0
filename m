From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crystal: 1.19.2 -> 1.20.3
Date: Thu, 23 Apr 2026 19:32:52 +0000
Message-ID: <512881.patch.456f4a6060e3@nixpkgs.nixlore.dev>
In-Reply-To: <512881@nixpkgs.nixlore.dev>
References: <512881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512881/commits/456f4a6060e387a453d6a22e2def39af624722c2
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 730212b5d441..3fb917cb20d7 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -366,5 +366,5 @@ rec {
     doCheck = false;
   };
 
-  crystal = crystal_1_19;
+  crystal = crystal_1_20;
 }
