From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic-rest-server: 0.14.0 -> 0.15.0
Date: Mon, 23 Nov 2026 23:15:07 +0000
Message-ID: <592319.patch.35d1ba6377ae@nixpkgs.nixlore.dev>
In-Reply-To: <592319@nixpkgs.nixlore.dev>
References: <592319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592319/commits/35d1ba6377aecc56d9765b6b9f647e402cb46c0e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc0969770bfcc85ee1cd96b5094b5dfb21b311d1)
---
 pkgs/by-name/re/restic-rest-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restic-rest-server/package.nix b/pkgs/by-name/re/restic-rest-server/package.nix
index e44d79a9e7ab..2930683587c3 100644
--- a/pkgs/by-name/re/restic-rest-server/package.nix
+++ b/pkgs/by-name/re/restic-rest-server/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "restic-rest-server";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "restic";
     repo = "rest-server";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cWnZ91mrllhTlCLb+BoJMXqUON2wOWCqVShg+NKU7gs=";
+    hash = "sha256-J76xWPRpozNQl4JH5JowzSnEb040BnjJ6VuIUfUwdnw=";
   };
 
-  vendorHash = "sha256-Fg8dDqehART535LYEOLazQntUAKxv9nmBN1RByW4OYE=";
+  vendorHash = "sha256-nUVpHvnc6pIYkTBt1AOcssHPz9m8UoofxIiLC4m2k/0=";
 
   passthru.tests.restic = nixosTests.restic-rest-server;
 
