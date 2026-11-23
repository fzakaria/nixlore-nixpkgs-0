From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manga-tui: 0.10.0 -> 0.10.1
Date: Mon, 23 Nov 2026 00:35:33 +0000
Message-ID: <591918.patch.2144666398a0@nixpkgs.nixlore.dev>
In-Reply-To: <591918@nixpkgs.nixlore.dev>
References: <591918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591918/commits/2144666398a0f122be0f0e65b8a0330cf4d8f089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
index 3962c83a0208..20a62c05b3d2 100644
--- a/pkgs/by-name/ma/manga-tui/package.nix
+++ b/pkgs/by-name/ma/manga-tui/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "0.10.0";
+  version = "0.10.1";
 in
 rustPlatform.buildRustPackage {
   pname = "manga-tui";
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage {
     owner = "josueBarretogit";
     repo = "manga-tui";
     rev = "v${version}";
-    hash = "sha256-HD/27YFapOq32DE89Y6RNTBGHvpCbh/0fOhUECVe8sM=";
+    hash = "sha256-/H2PRUo+zKKhzxdYGG6WYp4U+HHAv1+0iw73iZHcKHQ=";
   };
 
-  cargoHash = "sha256-JvN9vG4kxmGd3odR/RnUV0dK7I94EEMITePyr0cP4pg=";
+  cargoHash = "sha256-KlMhFIp3DYGFNrXmwtXynjff0QlnwLLqnNf59JZoko8=";
 
   nativeBuildInputs = [ pkg-config ];
 
