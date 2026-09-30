From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts-color-emoji: 2.051 -> 2026-09-24-unicode18_0
Date: Wed, 30 Sep 2026 15:05:35 +0000
Message-ID: <568697.patch.6afa6f808fe1@nixpkgs.nixlore.dev>
In-Reply-To: <568697@nixpkgs.nixlore.dev>
References: <568697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568697/commits/6afa6f808fe1ef34fd61729b260d18e01ae65595
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-color-emoji/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-color-emoji/package.nix b/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
index 7b45fff70a07..a3b18d80d4fa 100644
--- a/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
+++ b/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "noto-fonts-color-emoji";
-  version = "2.051";
+  version = "2026-09-24-unicode18_0";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "noto-emoji";
     rev = "v${version}";
-    hash = "sha256-qngf8t5fLYAOtO2GMhbMv7I34RO/eYfNawW+Th/uaYQ=";
+    hash = "sha256-Yxb2qLHTQl6ksk9DOvvvudAWlZ5pMfxOUeHGQoMnHHg=";
   };
 
   strictDeps = true;
