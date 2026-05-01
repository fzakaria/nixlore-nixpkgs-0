From: "DeveloperC" <DeveloperC@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsh-simple-abbreviations: adding __structuredAttrs = true;
Date: Fri, 01 May 2026 21:48:25 +0000
Message-ID: <515631.patch.763fbac26b36@nixpkgs.nixlore.dev>
In-Reply-To: <515631@nixpkgs.nixlore.dev>
References: <515631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515631/commits/763fbac26b3657acea18bddbf4cfe15cf7b33652
X-GitHub-Login: DeveloperC286
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-simple-abbreviations/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix b/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix
index 4ac019ea4079..46ee3f8f718f 100644
--- a/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix
+++ b/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix
@@ -6,6 +6,7 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
   pname = "zsh-simple-abbreviations";
   version = "1.1.0";
 
