From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pelican-wings: 1.0.0-rc.3 -> 1.0.0-rc.4
Date: Tue, 01 Dec 2026 14:56:39 +0000
Message-ID: <596136.patch.6a7e70ecfcd7@nixpkgs.nixlore.dev>
In-Reply-To: <596136@nixpkgs.nixlore.dev>
References: <596136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596136/commits/6a7e70ecfcd755d593cccbb902ba154665abd7fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15eadd7d073fc82996f6a19c686c3f0acf518f44)
---
 pkgs/by-name/pe/pelican-wings/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
index 60bc02964505..20ab5cf962f0 100644
--- a/pkgs/by-name/pe/pelican-wings/package.nix
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pelican-wings";
-  version = "1.0.0-rc.3";
+  version = "1.0.0-rc.4";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "wings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ycTb0LgwRHTEfo9sCiriYL4XoyGtDWa7bs2VgCZdp0g=";
+    hash = "sha256-oyBzRi//ljWRMhMpjDr569yTR2XJqtIxoLFCCTvu0Y8=";
   };
 
-  vendorHash = "sha256-q5VAvf2jRew7wHSoGSI4t7hUrHJ/o0NbQ5c0JFybgCo=";
+  vendorHash = "sha256-DqXKoi8uw5dbpK7tsu2qWq/kFG09SMX0HYhlE5JZng8=";
 
   env.CGO_ENABLED = "0";
 
