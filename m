From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timoni: 0.37.0 -> 0.38.0
Date: Wed, 02 Dec 2026 08:04:18 +0000
Message-ID: <596474.patch.b31251cfa229@nixpkgs.nixlore.dev>
In-Reply-To: <596474@nixpkgs.nixlore.dev>
References: <596474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596474/commits/b31251cfa229871cc9cefef05787a1dedf8c659e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timoni/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timoni/package.nix b/pkgs/by-name/ti/timoni/package.nix
index ed1f03d609e3..b20488c00afa 100644
--- a/pkgs/by-name/ti/timoni/package.nix
+++ b/pkgs/by-name/ti/timoni/package.nix
@@ -11,16 +11,16 @@
 # Requires Go 1.27; switch back to buildGoModule once the default is updated.
 buildGo127Module (finalAttrs: {
   pname = "timoni";
-  version = "0.37.0";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "stefanprodan";
     repo = "timoni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AO+o65cR697SlA742pzMP3RdVZi8hTNiaENUZhpgwvM=";
+    hash = "sha256-nuXrJGefURUuf8DHWpNsShhyY+P/kVv1HnvPLP7i1XU=";
   };
 
-  vendorHash = "sha256-iHZPXFFfuP5jsQP89cXiFGQ2Exucf2jqAG3xFogxs98=";
+  vendorHash = "sha256-wwHhPEsF5ngIjI8qNBb8RJ/sHSbop+GhVKSaPWyXNMQ=";
 
   subPackages = [ "cmd/timoni" ];
   nativeBuildInputs = [ installShellFiles ];
