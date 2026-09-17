From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatfiles: 1.0 -> 2.0
Date: Thu, 17 Sep 2026 09:35:50 +0000
Message-ID: <564153.patch.807852e9da47@nixpkgs.nixlore.dev>
In-Reply-To: <564153@nixpkgs.nixlore.dev>
References: <564153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564153/commits/807852e9da473a87011c02ae5dabb41a99508ffd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatfiles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatfiles/package.nix b/pkgs/by-name/wh/whatfiles/package.nix
index cf852e6bfbee..8cfcb7f8bd9d 100644
--- a/pkgs/by-name/wh/whatfiles/package.nix
+++ b/pkgs/by-name/wh/whatfiles/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatfiles";
-  version = "1.0";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "spieglt";
     repo = "whatfiles";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5Ju9g7/B9uxLkQzV/MN3vBkjve4EAMseO6K4HTAoS/o=";
+    hash = "sha256-MtYoKY33HjjxN+z4w5pKJ4n0v4xVygR/aLTd+qygODo=";
   };
 
   installPhase = ''
