From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-hostname: 0-unstable-2026-05-12 -> 0-unstable-2026-12-02
Date: Thu, 21 May 2026 16:43:58 +0000
Message-ID: <522717.patch.6a632a4d18a1@nixpkgs.nixlore.dev>
In-Reply-To: <522717@nixpkgs.nixlore.dev>
References: <522717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522717/commits/6a632a4d18a1fa4a268f7d37131135eeb471721e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-hostname/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
index f7cd423ec8e4..61fa0b05c6ae 100644
--- a/pkgs/by-name/uu/uutils-hostname/package.nix
+++ b/pkgs/by-name/uu/uutils-hostname/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-hostname";
-  version = "0-unstable-2026-05-12";
+  version = "0-unstable-2026-12-02";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "hostname";
-    rev = "e249b7e976b31116b90531672e7b3e414d599345";
-    hash = "sha256-SU/Tm8Q/+AKvf+O+tERGBlVMgifwByg6dQpZCcENYXo=";
+    rev = "8ceec16ea2c93227ecda35e1651f6175a8e422f7";
+    hash = "sha256-/+QNqws300atR6QtUlS8UdN7Y9bmUdSVgZkldWnMrWc=";
   };
 
-  cargoHash = "sha256-WlXYGvzbdcGb7qWB3L00oJpMZROmKq6zDrtSj6OwtYA=";
+  cargoHash = "sha256-M9Un5gf6WXH5vS7Y+yWkSz5wPrN+Z4o4KdOFLmMVehw=";
 
   cargoBuildFlags = [ "--package=uu_hostname" ];
 
