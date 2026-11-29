From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpdump: 2.00 -> 2.01
Date: Sun, 29 Nov 2026 21:53:22 +0000
Message-ID: <595248.patch.99526d7af544@nixpkgs.nixlore.dev>
In-Reply-To: <595248@nixpkgs.nixlore.dev>
References: <595248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595248/commits/99526d7af5448f2cfb2b138144d0eba518bf9e18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpdump/package.nix b/pkgs/by-name/dh/dhcpdump/package.nix
index 55a9ca58d2ba..89040a9dfe1e 100644
--- a/pkgs/by-name/dh/dhcpdump/package.nix
+++ b/pkgs/by-name/dh/dhcpdump/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dhcpdump";
-  version = "2.00";
+  version = "2.01";
 
   src = fetchFromGitHub {
     owner = "dhcpdump-org";
     repo = "dhcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yIrB8ALkaewRpZduKCnnrpnr+H7mHSv9wrFAQaeQ8HU=";
+    hash = "sha256-M65Ho/WgWJI6LQOvCM5lfTFcBqSh22oNiK3mWoQLKEM=";
   };
 
   strictDeps = true;
