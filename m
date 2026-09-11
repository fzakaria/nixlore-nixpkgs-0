From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-guest-oslogin: 20260214.00 -> 20261204.00
Date: Fri, 11 Sep 2026 06:42:46 +0000
Message-ID: <562172.patch.9a028402695e@nixpkgs.nixlore.dev>
In-Reply-To: <562172@nixpkgs.nixlore.dev>
References: <562172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562172/commits/9a028402695e94a5110b084e3b6412ba92e4d80f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-guest-oslogin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
index c7098352f8f0..932f8f7593b4 100644
--- a/pkgs/by-name/go/google-guest-oslogin/package.nix
+++ b/pkgs/by-name/go/google-guest-oslogin/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-guest-oslogin";
-  version = "20260214.00";
+  version = "20261204.00";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "guest-oslogin";
     rev = finalAttrs.version;
-    hash = "sha256-xMelRZ3OGQwZLOC03TjpUcXWqsViVWffIZcSVLz58S4=";
+    hash = "sha256-yoQPtLrbTGN7PnQrImyfeHtM4An01or4dSgzzww6soM=";
   };
 
   postPatch = ''
