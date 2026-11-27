From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starfetch: 0.0.4 -> 0.0.5
Date: Fri, 27 Nov 2026 14:57:00 +0000
Message-ID: <594212.patch.b6f093ed1e5d@nixpkgs.nixlore.dev>
In-Reply-To: <594212@nixpkgs.nixlore.dev>
References: <594212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594212/commits/b6f093ed1e5d6117717c00a6389bf8476ade81b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starfetch/package.nix b/pkgs/by-name/st/starfetch/package.nix
index ad7e1e96e783..fa4b3e204f17 100644
--- a/pkgs/by-name/st/starfetch/package.nix
+++ b/pkgs/by-name/st/starfetch/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "starfetch";
-  version = "0.0.4";
+  version = "0.0.5";
 
   src = fetchFromGitHub {
     owner = "Haruno19";
     repo = "starfetch";
     rev = finalAttrs.version;
-    sha256 = "sha256-I2M/FlLRkGtD2+GcK1l5+vFsb5tCb4T3UJTPxRx68Ww=";
+    sha256 = "sha256-Wv8rkNvBs1lkAYFI1fzP9ZEE9lkX0OCFazFNO+COMxY=";
   };
 
   postPatch = ''
