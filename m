From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs-cli: 0.1.37 -> 0.1.39
Date: Mon, 23 Nov 2026 16:16:33 +0000
Message-ID: <592178.patch.8e47b83c980a@nixpkgs.nixlore.dev>
In-Reply-To: <592178@nixpkgs.nixlore.dev>
References: <592178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592178/commits/8e47b83c980ad09b6018a4fa070ae499f84c4965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs-cli/package.nix b/pkgs/by-name/ru/rustfs-cli/package.nix
index 0b4c6248e335..5eeb02b9ece3 100644
--- a/pkgs/by-name/ru/rustfs-cli/package.nix
+++ b/pkgs/by-name/ru/rustfs-cli/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs-cli";
-  version = "0.1.37";
+  version = "0.1.39";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5qBjTNnfVv4fsFXFkvkJyuZ0lmE9ZE7bEmuAmcg1388=";
+    hash = "sha256-mCuhQcoRxEbIWXM3oXBwtuFF+ZTFGX1yULbVgHMXu/A=";
   };
 
-  cargoHash = "sha256-+iaR7BwlWeyiz9L2b2vsQelMTPaux4LDbXDuLGAR4Ng=";
+  cargoHash = "sha256-EAu73ThGyW/nh7WHPvNtS/b72OYFRmwfiU0DMRp3Wcg=";
 
   nativeBuildInputs = [ pkg-config ];
 
