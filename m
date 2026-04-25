From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nix-inspect: build against nixComponents_2_31
Date: Sat, 25 Apr 2026 11:05:42 +0000
Message-ID: <513339.patch.682107628095@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339/commits/682107628095232f872f04f7250e46e2d2dec644
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-inspect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
index 838cdda8bec7..f1563fca7d59 100644
--- a/pkgs/by-name/ni/nix-inspect/package.nix
+++ b/pkgs/by-name/ni/nix-inspect/package.nix
@@ -12,7 +12,7 @@
   fetchpatch2,
 }:
 let
-  nixComponents = nixVersions.nixComponents_2_30;
+  nixComponents = nixVersions.nixComponents_2_31;
   src = fetchFromGitHub {
     owner = "bluskript";
     repo = "nix-inspect";
