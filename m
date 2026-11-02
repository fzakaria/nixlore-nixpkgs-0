From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotop-c: 1.32 -> 1.33
Date: Mon, 02 Nov 2026 19:07:25 +0000
Message-ID: <582358.patch.c447599b986e@nixpkgs.nixlore.dev>
In-Reply-To: <582358@nixpkgs.nixlore.dev>
References: <582358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582358/commits/c447599b986e1e793880b6517d56b6a746ef3c66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iotop-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iotop-c/package.nix b/pkgs/by-name/io/iotop-c/package.nix
index 6e1622a598c1..cef34e783682 100644
--- a/pkgs/by-name/io/iotop-c/package.nix
+++ b/pkgs/by-name/io/iotop-c/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iotop-c";
-  version = "1.32";
+  version = "1.33";
 
   src = fetchFromGitHub {
     owner = "Tomas-M";
     repo = "iotop";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ZmTrVxQrItQFhr87Wsob/KIM3uKD3NCXZD66E61soq4=";
+    sha256 = "sha256-9BxjAIcp5RITYj8GqVfkPb42Xl3yyETHTtrWXvXKPms=";
   };
 
   nativeBuildInputs = [ pkg-config ];
