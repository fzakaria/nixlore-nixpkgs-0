From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hareThirdParty.hare-json: 0.26.0.0 -> 0.26.3.0
Date: Thu, 03 Dec 2026 01:17:12 +0000
Message-ID: <596875.patch.3a9d202c4178@nixpkgs.nixlore.dev>
In-Reply-To: <596875@nixpkgs.nixlore.dev>
References: <596875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596875/commits/3a9d202c41782960784c1f392c3850a75cc55d5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-json/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-json/default.nix b/pkgs/development/hare-third-party/hare-json/default.nix
index 76111cb4e0b2..3a3b167ab6a8 100644
--- a/pkgs/development/hare-third-party/hare-json/default.nix
+++ b/pkgs/development/hare-third-party/hare-json/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-json";
-  version = "0.26.0.0";
+  version = "0.26.3.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-json";
     tag = finalAttrs.version;
-    hash = "sha256-vAT10QGFwazM5PYLQpW0ebFGa2sScXWM87jzI+m4/eM=";
+    hash = "sha256-A7jV567blSRtljeKhwiwf5Veu/oXn6CmRXUCbrap2Ww=";
   };
 
   nativeBuildInputs = [ hareHook ];
