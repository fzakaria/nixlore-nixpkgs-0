From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elk: fix pnpmDeps hash
Date: Fri, 06 Nov 2026 21:55:16 +0000
Message-ID: <584174.patch.8b7c4a237296@nixpkgs.nixlore.dev>
In-Reply-To: <584174@nixpkgs.nixlore.dev>
References: <584174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584174/commits/8b7c4a23729665584360d560d294b591ea63122c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elk/package.nix b/pkgs/by-name/el/elk/package.nix
index a7e8ca6a94dc..b1b9d670a37e 100644
--- a/pkgs/by-name/el/elk/package.nix
+++ b/pkgs/by-name/el/elk/package.nix
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       src
       ;
     fetcherVersion = 4;
-    hash = "sha256-+5hbR1nBInUKTalF7ZHMqPfi/etplR5aNsEE/a/ZASs=";
+    hash = "sha256-a8BKOdUiX0N615LjQetmpVv8Cyfu81NVEOu6fKJngE0=";
   };
 
   env.NUXT_TELEMETRY_DISABLED = "1";
