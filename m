From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelican-wings: 1.0.0-rc.2 -> 1.0.0-rc.3
Date: Wed, 25 Nov 2026 08:25:06 +0000
Message-ID: <592926.patch.d8c2adf6c7d8@nixpkgs.nixlore.dev>
In-Reply-To: <592926@nixpkgs.nixlore.dev>
References: <592926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592926/commits/d8c2adf6c7d86d5883435e515c16958e5156ab92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18c27e417f12442172b54163b69537433debe014)
---
 pkgs/by-name/pe/pelican-wings/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
index 0fcd3309bf17..60bc02964505 100644
--- a/pkgs/by-name/pe/pelican-wings/package.nix
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pelican-wings";
-  version = "1.0.0-rc.2";
+  version = "1.0.0-rc.3";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "wings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BYrBL1zXygPLZKGfsLrrRDzIrTWvSn5F1Z3sVoTgGTA=";
+    hash = "sha256-ycTb0LgwRHTEfo9sCiriYL4XoyGtDWa7bs2VgCZdp0g=";
   };
 
-  vendorHash = "sha256-mOba5VECZIj+u9Dw1nOdaxom/zV4PltEE4QpqbHDdTw=";
+  vendorHash = "sha256-q5VAvf2jRew7wHSoGSI4t7hUrHJ/o0NbQ5c0JFybgCo=";
 
   env.CGO_ENABLED = "0";
 
