From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cqlsh-rs: 0.5.15 -> 0.5.17
Date: Sat, 08 Aug 2026 12:16:51 +0000
Message-ID: <550466.patch.6292f3659325@nixpkgs.nixlore.dev>
In-Reply-To: <550466@nixpkgs.nixlore.dev>
References: <550466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550466/commits/6292f3659325af7774d56129ce3d72162c24aee1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cqlsh-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cq/cqlsh-rs/package.nix b/pkgs/by-name/cq/cqlsh-rs/package.nix
index b733bff5434d..02510c4409f5 100644
--- a/pkgs/by-name/cq/cqlsh-rs/package.nix
+++ b/pkgs/by-name/cq/cqlsh-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cqlsh-rs";
-  version = "0.5.15";
+  version = "0.5.17";
 
   src = fetchFromGitHub {
     owner = "scylladb";
     repo = "cqlsh-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mQE5um4jPFtHYR0YvFVCbmLq7d4DKmG77Klg5zw085Y=";
+    hash = "sha256-swilyE6culJzqwrMeL+zUhbK7eh4D2FASBUq7GGWDp4=";
   };
 
-  cargoHash = "sha256-oZhxw7P5MCOMBdxtHrwfaZd3gU0Zs6wQolYpOczoe0A=";
+  cargoHash = "sha256-dLHziQjQ25xMSunPgXdDFfziONb7iIEhmx9FX4A8i6w=";
 
   strictDeps = true;
   __structuredAttrs = true;
