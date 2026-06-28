From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nix-plugins: build against nixComponents_2_31
Date: Sun, 28 Jun 2026 17:21:16 +0000
Message-ID: <536372.patch.087dfc42acba@nixpkgs.nixlore.dev>
In-Reply-To: <536372@nixpkgs.nixlore.dev>
References: <536372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536372/commits/087dfc42acba69f422d5b9489f3a3eb40ce0d054
X-GitHub-Login: xokdvium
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
