From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.pgp-true-end-to-end: 2.0.0 -> 2.0.1
Date: Sun, 25 Oct 2026 10:05:26 +0000
Message-ID: <578731.patch.5889bf1d5903@nixpkgs.nixlore.dev>
In-Reply-To: <578731@nixpkgs.nixlore.dev>
References: <578731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578731/commits/5889bf1d5903372f8b055b3501497e76dcf2eb44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..528c735341c2 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -193,12 +193,12 @@ in
   });
   pgp-true-end-to-end = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-pgp-true-end-to-end";
-    version = "2.0.0";
+    version = "2.0.1";
     src = fetchFromGitHub {
       owner = "paulhenry46";
       repo = "pgp-plugin";
       tag = finalAttrs.version;
-      hash = "sha256-VFX6kiOf0UclAT1Tntg3vmfBUK5Kevh0Vq57XEizcWA=";
+      hash = "sha256-r6Kop5M6hN85MnykA6uozIik3oxek+h89t18buqq/88=";
     };
     npmDepsHash = "sha256-O84i5VyIJ+MlhQAJhXRjmlzmwPl910HTFwFWg/vzrUE=";
     meta = {
