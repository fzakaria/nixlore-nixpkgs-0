From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.5.1 -> 3.5.2
Date: Tue, 16 Sep 2025 12:43:04 +0000
Message-ID: <443417.patch.8e15ec59f2df@nixpkgs.nixlore.dev>
In-Reply-To: <443417@nixpkgs.nixlore.dev>
References: <443417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443417/commits/8e15ec59f2df4642b5f2141578f5c625b93e3912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 1528ee9696ef..16d72f3303f3 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -8,12 +8,12 @@
 
 buildGo124Module (finalAttrs: {
   pname = "traefik";
-  version = "3.5.1";
+  version = "3.5.2";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-rmw9D0nYBFsxBhlVyxUHOSszSeVl0Wme7Pj/pCvPxsA=";
+    hash = "sha256-ccayxpXbMBSaSHM1E5Q3UmiNjNJen+0xQVNmth1sMSs=";
     stripRoot = false;
   };
 
