From: "phuclee" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mise: 2026.10.3 -> 2026.10.11
Date: Thu, 15 Oct 2026 13:19:17 +0000
Message-ID: <574454.patch.33c147db6a52@nixpkgs.nixlore.dev>
In-Reply-To: <574454@nixpkgs.nixlore.dev>
References: <574454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574454/commits/33c147db6a5203ea145d177e76d22bba6ff7d0e9
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 8d4a298d7378..fdb15eebb96c 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.10.3";
+  version = "2026.10.11";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w9d/S1+4JBBWmZoLpVU1I4OiRJNGXSIoRHvtAkoR5Y0=";
+    hash = "sha256-J43v+sQJAbbleZ1YYSKGSQdW1HxuWXN894CeqGZQce0=";
   };
 
-  cargoHash = "sha256-gkCta9qiXKUmUnp6FfLStE5IM6ax/nmjMzQ+SDNg77U=";
+  cargoHash = "sha256-mYECkQFXDSOX1xz1yvXY+5zZWJ5xLO7MBXCwHWwS24E=";
 
   nativeBuildInputs = [
     installShellFiles
