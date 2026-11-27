From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cedar: 4.14.1 -> 4.15.0
Date: Fri, 27 Nov 2026 01:06:41 +0000
Message-ID: <593933.patch.341a4e8fc89b@nixpkgs.nixlore.dev>
In-Reply-To: <593933@nixpkgs.nixlore.dev>
References: <593933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593933/commits/341a4e8fc89bddc6cf6f4b82f147624b43c6d9e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cedar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cedar/package.nix b/pkgs/by-name/ce/cedar/package.nix
index db9c288a27d2..be84e37087b2 100644
--- a/pkgs/by-name/ce/cedar/package.nix
+++ b/pkgs/by-name/ce/cedar/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cedar";
-  version = "4.14.1";
+  version = "4.15.0";
 
   src = fetchFromGitHub {
     owner = "cedar-policy";
     repo = "cedar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MdHongi0OeKKHh0lgf9AogwVDUV6SmogU3I5GFQ6Lts=";
+    hash = "sha256-m0BOFDKmfjAV07AUsEWcHJmZuYnTg8UDPBX6aGWkSw8=";
   };
 
-  cargoHash = "sha256-/4meYPBxeygCke6r9vUikdyA9Ep+BrvTHDuDAi7WfLQ=";
+  cargoHash = "sha256-AwIPsUYhEXWf/iS2cX44xoZ19LmPI0vfuRyFuTAklX4=";
 
   cargoBuildFlags = [
     "--bin"
