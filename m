From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-env: 1.6.1 -> 1.7.0
Date: Wed, 22 Jul 2026 14:12:26 +0000
Message-ID: <544571.patch.8fd082ce8a52@nixpkgs.nixlore.dev>
In-Reply-To: <544571@nixpkgs.nixlore.dev>
References: <544571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544571/commits/8fd082ce8a5277e53529555a66b9955c54689e7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-env/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-env/package.nix b/pkgs/by-name/do/docker-credential-env/package.nix
index 576d48462d66..93caed4ed95c 100644
--- a/pkgs/by-name/do/docker-credential-env/package.nix
+++ b/pkgs/by-name/do/docker-credential-env/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-credential-env";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "isometry";
     repo = "docker-credential-env";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EqSlbgGOuGQ2Y7aZ4MqUBgWK0aVI7Afi/KAxfdVu0zE=";
+    hash = "sha256-KsOLY1XDJVrsm2rnDCffPqtlD2yw+arWsJaItwoOyUQ=";
   };
 
-  vendorHash = "sha256-JTrFRpRjdLXKTvj7I2KYcIsFfuWLHPnjKV+3Q6b6DDs=";
+  vendorHash = "sha256-Qr6T7NJaJcFD0EYuPS7mWJi0tjyut1aQ+Wbarc0tpGY=";
 
   ldflags =
     let
