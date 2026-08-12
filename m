From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-07-23 -> 0-unstable-2026-09-13
Date: Wed, 12 Aug 2026 12:53:22 +0000
Message-ID: <551874.patch.f91f49ab6e98@nixpkgs.nixlore.dev>
In-Reply-To: <551874@nixpkgs.nixlore.dev>
References: <551874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551874/commits/f91f49ab6e98082de6852c82cf44856ffc735186
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 7fe80b261ab2..dcb4a7c83fc3 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-07-23";
+  version = "0-unstable-2026-09-13";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "3fe400c13246e09469afca86df37cdc6fe7c3ee9";
-    hash = "sha256-+wLO374SJu4Sk7GKwJkg6UOxWmJ1ApIfLt3Hw89/dXU=";
+    rev = "64f7f697dfff1a24457b00cd93ca5c30c866f34e";
+    hash = "sha256-puqXa3OpHyzPpOYuf/SicoMJTNDf0hovLE/TOhmBDSw=";
   };
 
   vendorHash = "sha256-+9i4dlxcxXw0WpeuHhnxli2qhB6IWOc4babuJXIO4wA=";
