From: =?utf-8?q?Max_Str=C3=BCbing?= <mxstrbng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-search-cli: 0.2-unstable-2024-09-24 -> 0.3-unstable-2025-12-03
Date: Sat, 11 Oct 2025 13:19:07 +0000
Message-ID: <450993.patch.0edccff9ede4@nixpkgs.nixlore.dev>
In-Reply-To: <450993@nixpkgs.nixlore.dev>
References: <450993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450993/commits/0edccff9ede4e9efe0ac0b94fb0cfcf3b2b73a31
X-GitHub-Login: mstruebing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-search-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
index e5198fb28a7c..8a6ba783cb83 100644
--- a/pkgs/by-name/ni/nix-search-cli/package.nix
+++ b/pkgs/by-name/ni/nix-search-cli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "nix-search-cli";
-  version = "0.2-unstable-2024-09-24";
+  version = "0.3-unstable-2025-12-03";
 
   src = fetchFromGitHub {
     owner = "peterldowns";
     repo = "nix-search-cli";
-    rev = "7d6b4c501ee448dc2e5c123aa4c6d9db44a6dd12";
-    hash = "sha256-0Zms/QVCUKxILLLJYsaodSW64DJrVr/yB13SnNL8+Wg=";
+    rev = "ab0d5156c1e3b383c250ff273639cd3dea6de2d9";
+    hash = "sha256-NGL9jj4y16+d0Es7aK1oxqAimZn7sdJDAxVkcY3CTcg=";
   };
 
-  vendorHash = "sha256-RZuB0aRiMSccPhX30cGKBBEMCSvmC6r53dWaqDYbmyA=";
+  vendorHash = "sha256-VlJ2OuHOTqIJeGUm2NbBiz33i8QTxaZnnm0JkVGkw1U=";
 
   passthru.updateScript = unstableGitUpdater { };
 
