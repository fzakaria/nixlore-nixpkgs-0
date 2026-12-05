From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsda-doom: 0.30.1 -> 0.30.2
Date: Sat, 05 Dec 2026 18:43:29 +0000
Message-ID: <598058.patch.4229f6c74ab1@nixpkgs.nixlore.dev>
In-Reply-To: <598058@nixpkgs.nixlore.dev>
References: <598058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598058/commits/4229f6c74ab10dd1933146f5b59cdf2c15c4e61c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-doom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
index 38bd02455ecb..2a09afe051c8 100644
--- a/pkgs/by-name/ds/dsda-doom/package.nix
+++ b/pkgs/by-name/ds/dsda-doom/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsda-doom";
-  version = "0.30.1";
+  version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "dsda-org";
     repo = "dsda-doom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vnjXLYjWZyaBKQxrLdNgSi5ojONYKaF0O+u173/T2ug=";
+    hash = "sha256-r+TTULOTHuW65OCVFheRbI6pWhVEJp7vtUu9yrubgu0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/prboom2";
