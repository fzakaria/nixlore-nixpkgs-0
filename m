From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-lighthouse: 13.6.0 -> 13.7.0
Date: Mon, 07 Dec 2026 09:27:35 +0000
Message-ID: <598674.patch.34f14ae3ba99@nixpkgs.nixlore.dev>
In-Reply-To: <598674@nixpkgs.nixlore.dev>
References: <598674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598674/commits/34f14ae3ba99813cfc4bf44a57d6a30f7dac6a26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-lighthouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-lighthouse/package.nix b/pkgs/by-name/go/google-lighthouse/package.nix
index 330b1f6d1e6c..64f7d0a621c2 100644
--- a/pkgs/by-name/go/google-lighthouse/package.nix
+++ b/pkgs/by-name/go/google-lighthouse/package.nix
@@ -13,18 +13,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-lighthouse";
-  version = "13.6.0";
+  version = "13.7.0";
 
   src = fetchFromGitHub {
     owner = "GoogleChrome";
     repo = "lighthouse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ssJpk56xoms5TxTjt4yfggHLxOWcJv0s6+ZH4JLO/uc=";
+    hash = "sha256-pDtB0vFXRS6UBuLqqf13qMoNvMfW5eNl8CpGMk2tIpE=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-vtkAeb3InNBq5tHmYWq3vhmPVWrGHYTYiL8LchjzcEU=";
+    hash = "sha256-90kT+uIxQidTBFfSOwu01V+ry9YT41d8KL9ZWnGsPcE=";
   };
 
   yarnBuildScript = "build-report";
