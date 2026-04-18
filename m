From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tscli: 0.3.0 -> 0.8.0
Date: Sat, 18 Apr 2026 22:48:46 +0000
Message-ID: <511255.patch.6823dd708141@nixpkgs.nixlore.dev>
In-Reply-To: <511255@nixpkgs.nixlore.dev>
References: <511255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511255/commits/6823dd7081415e91554579a90624b612c88ff183
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tscli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tscli/package.nix b/pkgs/by-name/ts/tscli/package.nix
index f4a475155e76..250400624ee7 100644
--- a/pkgs/by-name/ts/tscli/package.nix
+++ b/pkgs/by-name/ts/tscli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tscli";
-  version = "0.3.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "jaxxstorm";
     repo = "tscli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vCRRPVQIMpVZr45dwKNCcA53j5lkGY8FvfXLmy/H5G8=";
+    hash = "sha256-3rTIg2VKn0EnuyuHoBeKu7Ax2o0V7RdP11SCqRHtHRQ=";
   };
 
-  vendorHash = "sha256-sVpwrdA30QklyFVdg+F1k27fbJFWIVCAJi+NN0XVQOw=";
+  vendorHash = "sha256-qm9IA0N8FWZw4lGh+bh9xJYasgii0xzoYSRJhrhx1vg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
