From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijq: 1.3.0 -> 1.4.0
Date: Fri, 31 Jul 2026 04:22:36 +0000
Message-ID: <547635.patch.f5213a072c5f@nixpkgs.nixlore.dev>
In-Reply-To: <547635@nixpkgs.nixlore.dev>
References: <547635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547635/commits/f5213a072c5f8cd59c30dbe8ae07e30db8841dad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ij/ijq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
index 3e980514f433..a089666fec7d 100644
--- a/pkgs/by-name/ij/ijq/package.nix
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -11,13 +11,13 @@
 
 buildGo126Module (finalAttrs: {
   pname = "ijq";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromCodeberg {
     owner = "gpanders";
     repo = "ijq";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U4UKhWI/xd7+rLa350oIFlCqbiMSZe3ztPFR0uierOo=";
+    hash = "sha256-iZkDGmWmpuVNAY6HfyhcC70K2DMUb0sUBbt9wxgqHwU=";
   };
 
   vendorHash = "sha256-aU/0CIbI49OwgY6ioT50uPxld/rHAve3+KoILgPpWSQ=";
