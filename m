From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clipboard: 2.2.1 -> 2.3.0
Date: Mon, 23 Mar 2026 00:49:57 +0000
Message-ID: <502362.patch.67ee2c420624@nixpkgs.nixlore.dev>
In-Reply-To: <502362@nixpkgs.nixlore.dev>
References: <502362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502362/commits/67ee2c420624d77172c8341c64117937bb0fc442
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clipboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clipboard/package.nix b/pkgs/by-name/wl/wl-clipboard/package.nix
index e7ee417b46cb..e74a3dec4505 100644
--- a/pkgs/by-name/wl/wl-clipboard/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-clipboard";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "bugaevc";
     repo = "wl-clipboard";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BYRXqVpGt9FrEBYQpi2kHPSZyeMk9o1SXkxjjcduhiY=";
+    hash = "sha256-c/EfjrA4H/MiedSVWLN6ZUipxwcsmBueeYJu5b09MGc=";
   };
 
   strictDeps = true;
