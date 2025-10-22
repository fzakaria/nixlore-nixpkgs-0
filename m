From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] cosmic-osd: 1.0.0-beta.2 -> 1.0.0-beta.3
Date: Wed, 22 Oct 2025 20:20:43 +0000
Message-ID: <454667.patch.f9652e33a7b7@nixpkgs.nixlore.dev>
In-Reply-To: <454667@nixpkgs.nixlore.dev>
References: <454667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454667/commits/f9652e33a7b75df1ec401fe16603ef1887ee4778
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-osd/compare/epoch-1.0.0-beta.2...epoch-1.0.0-beta.3
---
 pkgs/by-name/co/cosmic-osd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
index 32ae263c5019..12e1bc5eef1f 100644
--- a/pkgs/by-name/co/cosmic-osd/package.nix
+++ b/pkgs/by-name/co/cosmic-osd/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-osd";
-  version = "1.0.0-beta.2";
+  version = "1.0.0-beta.3";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
