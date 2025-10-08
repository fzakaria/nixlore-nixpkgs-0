From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vault: 1.20.2 -> 1.20.3
Date: Wed, 08 Oct 2025 23:41:36 +0000
Message-ID: <450117.patch.8600fcf82173@nixpkgs.nixlore.dev>
In-Reply-To: <450117@nixpkgs.nixlore.dev>
References: <450117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450117/commits/8600fcf821736a977c14b619999ee831732a12a9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/vault/compare/v1.20.2...v1.20.3

Changelog: https://github.com/hashicorp/vault/blob/v1.20.3/CHANGELOG.md
(cherry picked from commit a979ca95310b2e8bb510d84ca9514cae2bc8ef93)
---
 pkgs/by-name/va/vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 5419eb796273..65e1b450483a 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.20.2";
+  version = "1.20.3";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    hash = "sha256-QkBSHkXP67khJa/Ju7yx97ibOU3BcBt6tOHnS0rYvZM=";
+    hash = "sha256-q7Uz8gq092JU1v6sEQvraV6wxgBEGGnZFCBEw2f9GMw=";
   };
 
-  vendorHash = "sha256-O7T7DO3RCQVBBDvFSLAgoD8tJRMJpb4/3ch7OYk4bIk=";
+  vendorHash = "sha256-504WH4KaL1ecsuwXlELKhpbHHK67IcaI+I4DvEQerwA=";
 
   proxyVendor = true;
 
