From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nix-plugins: build against nixComponents_2_31
Date: Sat, 25 Apr 2026 11:05:41 +0000
Message-ID: <513339.patch.dc360e89af5e@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339/commits/dc360e89af5e9d52540694fdc0c21df3c751f3dd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-plugins/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
index c889a9cbd29b..adf934991061 100644
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ b/pkgs/by-name/ni/nix-plugins/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nixVersions,
-  nixComponents ? nixVersions.nixComponents_2_30,
+  nixComponents ? nixVersions.nixComponents_2_31,
   cmake,
   pkg-config,
   boost,
