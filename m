From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.external-link-warning: 1.2.1 -> 2.0.0
Date: Wed, 09 Dec 2026 12:41:49 +0000
Message-ID: <599815.patch.1f3755481402@nixpkgs.nixlore.dev>
In-Reply-To: <599815@nixpkgs.nixlore.dev>
References: <599815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599815/commits/1f375548140274167cf9a7b2418407f0551aa235
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..3557d755a788 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -80,10 +80,10 @@ in
   });
   external-link-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-link-warning";
-    version = "1.2.1";
+    version = "2.0.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-link-warning/${finalAttrs.version}";
-      hash = "sha256-FHq3l5yhVpwcgzbXMI7L5l6+wVwRODm56SJSFQuaRAY=";
+      hash = "sha256-LU7GuFenFdgfUENhYi5aSxGtYUFnHdCzYJCnYmTimZE=";
       extension = "zip";
       stripRoot = false;
     };
