From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] terraform-config-inspect: 0-unstable-2026-02-24 -> 0-unstable-2026-07-09
Date: Tue, 14 Jul 2026 17:07:59 +0000
Message-ID: <541878.patch.d97c3cd4ab87@nixpkgs.nixlore.dev>
In-Reply-To: <541878@nixpkgs.nixlore.dev>
References: <541878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541878/commits/d97c3cd4ab8739b80b633ac2ef0e19c0e7b68ad7
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fb7d5e459a5de43fd9674a9a498aa4375aff91d)
---
 pkgs/by-name/te/terraform-config-inspect/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform-config-inspect/package.nix b/pkgs/by-name/te/terraform-config-inspect/package.nix
index 302b1d434ae5..073b95d91a27 100644
--- a/pkgs/by-name/te/terraform-config-inspect/package.nix
+++ b/pkgs/by-name/te/terraform-config-inspect/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule {
   pname = "terraform-config-inspect";
-  version = "0-unstable-2026-02-24";
+  version = "0-unstable-2026-07-09";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "terraform-config-inspect";
-    rev = "813a9753022088a8e29290e3ba8806131a3329c2";
-    hash = "sha256-kjX7tSU5p5kssqIDnxuLyfmUul8UH83Aeq7ftN0HJCM=";
+    rev = "2fb54c236733ee65ee877105d595c124c993c64d";
+    hash = "sha256-f8DyPP0XhOlgVdp0yjjFVyjaO2+ypfMfEEv6lwA8u3M=";
   };
 
   vendorHash = "sha256-iYrSk9JqxvhYSJuSv/nhZep41gRr644ZzGFWXMGQgyc=";
