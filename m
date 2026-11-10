From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-env: 1.7.0 -> 1.8.0
Date: Tue, 10 Nov 2026 01:15:54 +0000
Message-ID: <585831.patch.4054f6317c05@nixpkgs.nixlore.dev>
In-Reply-To: <585831@nixpkgs.nixlore.dev>
References: <585831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585831/commits/4054f6317c051b98dd0a3753018250269823c218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-env/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-env/package.nix b/pkgs/by-name/do/docker-credential-env/package.nix
index 93caed4ed95c..a8f8f95eab93 100644
--- a/pkgs/by-name/do/docker-credential-env/package.nix
+++ b/pkgs/by-name/do/docker-credential-env/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-credential-env";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "isometry";
     repo = "docker-credential-env";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KsOLY1XDJVrsm2rnDCffPqtlD2yw+arWsJaItwoOyUQ=";
+    hash = "sha256-Aw/dJBHG6tAphyr4K/DEW3M+ICbtaz8AcNeTB8tVP7U=";
   };
 
   vendorHash = "sha256-Qr6T7NJaJcFD0EYuPS7mWJi0tjyut1aQ+Wbarc0tpGY=";
