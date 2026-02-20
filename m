From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-acl: 0.0.1-unstable-2026-02-12 -> 0.0.1-unstable-2026-02-19
Date: Fri, 20 Feb 2026 04:01:31 +0000
Message-ID: <492350.patch.b4d6c5255368@nixpkgs.nixlore.dev>
In-Reply-To: <492350@nixpkgs.nixlore.dev>
References: <492350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492350/commits/b4d6c5255368f60a9016dc43894709b73f3250e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-acl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-acl/package.nix b/pkgs/by-name/uu/uutils-acl/package.nix
index d8f668478503..b87b44ebfeb6 100644
--- a/pkgs/by-name/uu/uutils-acl/package.nix
+++ b/pkgs/by-name/uu/uutils-acl/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-acl";
-  version = "0.0.1-unstable-2026-02-12";
+  version = "0.0.1-unstable-2026-02-19";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "acl";
-    rev = "67eeade4a032d75e953981061ad43df60c345ae0";
-    hash = "sha256-z2VkJcVYH7NYX6Asa6DQ0/2HYNZyaQB6Fp2fok67dbA=";
+    rev = "c417e350e7280a6ac41e26d8d658fc78e8abaf97";
+    hash = "sha256-H/yYSAfV0o5Qt/KdGMqGhvUYXq5JRx4fReMuK1tHFAQ=";
   };
 
-  cargoHash = "sha256-EjiRMJ62XljHjm1e9gIX4BVE416IccVpCUe5L3cDn5k=";
+  cargoHash = "sha256-p0JDeNLKkjmGsZ9fF/9Xm+0pc00pzY8pgWb4B82D6vE=";
 
   checkFlags = [
     # Operation not supported
