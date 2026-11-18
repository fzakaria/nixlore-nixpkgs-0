From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minify: 2.24.25 -> 2.25.0
Date: Wed, 18 Nov 2026 16:35:21 +0000
Message-ID: <589987.patch.49cfad92f33d@nixpkgs.nixlore.dev>
In-Reply-To: <589987@nixpkgs.nixlore.dev>
References: <589987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589987/commits/49cfad92f33d151d92cad2098999628f069eb7a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minify/package.nix b/pkgs/by-name/mi/minify/package.nix
index 9217e87134c2..663106fceff9 100644
--- a/pkgs/by-name/mi/minify/package.nix
+++ b/pkgs/by-name/mi/minify/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "minify";
-  version = "2.24.25";
+  version = "2.25.0";
 
   src = fetchFromGitHub {
     owner = "tdewolff";
     repo = "minify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PA3bAgB+6sfUMV4E2ioDrDCuNveEBoebfF+U7tocwWs=";
+    hash = "sha256-Ad5FtSuiO5XYNDQzHxKVq5Mje0YQH07DHWpjHjnZlrs=";
   };
 
-  vendorHash = "sha256-mUb7u4+jYQoRHoz5+IhSTxwq8l7jzkKayq8qyW9nBG8=";
+  vendorHash = "sha256-enDt9HKngsTFkEjetwGhw1RqqrblQrSSOr0/p3hg83s=";
 
   nativeBuildInputs = [ installShellFiles ];
 
