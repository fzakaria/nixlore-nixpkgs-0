From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.smime: 1.0.2 -> 1.5.0
Date: Wed, 18 Nov 2026 07:30:02 +0000
Message-ID: <589790.patch.cbcac33b05b7@nixpkgs.nixlore.dev>
In-Reply-To: <589790@nixpkgs.nixlore.dev>
References: <589790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589790/commits/cbcac33b05b7dc7013d1c20b7c6e5c98cbbcfe15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..bfe1577db2ba 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -226,10 +226,10 @@ in
   });
   smime = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-smime";
-    version = "1.0.2";
+    version = "1.5.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/smime/${finalAttrs.version}";
-      hash = "sha256-BGOOkZu3EHCo4uM+g4B81B+6BoXGLlq++hfbevfpWVc=";
+      hash = "sha256-kPoauRyO6/i+Fx39sXE7HurkoXWEJbic9Vd5sV2aSYA=";
       extension = "zip";
       stripRoot = false;
     };
