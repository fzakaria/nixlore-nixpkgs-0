From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.6.0 -> 3.6.1
Date: Tue, 18 Nov 2025 09:35:52 +0000
Message-ID: <462839.patch.c750f01a5f74@nixpkgs.nixlore.dev>
In-Reply-To: <462839@nixpkgs.nixlore.dev>
References: <462839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462839/commits/c750f01a5f74a1b61fcec2cd8faaf746d80213be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 49d8068798f9..ecac726a9ec0 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -8,12 +8,12 @@
 
 buildGo124Module (finalAttrs: {
   pname = "traefik";
-  version = "3.6.0";
+  version = "3.6.1";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-yA20CfTIs3X1EzxqLIxrFSRa4MDg5mOfdPdNfiv1nn0=";
+    hash = "sha256-OUO+FSsFtblVQw1X4QJasOmTpDht3gpqQsguJAr6ZRc=";
     stripRoot = false;
   };
 
