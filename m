From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] src-cli: 8.0.0 -> 8.2.0
Date: Thu, 12 Nov 2026 04:32:51 +0000
Message-ID: <587018.patch.32e016e7a061@nixpkgs.nixlore.dev>
In-Reply-To: <587018@nixpkgs.nixlore.dev>
References: <587018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587018/commits/32e016e7a061c674c98cae0f77e0ffa79c772b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/src-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sr/src-cli/package.nix b/pkgs/by-name/sr/src-cli/package.nix
index dd1240523e25..e759ca62d183 100644
--- a/pkgs/by-name/sr/src-cli/package.nix
+++ b/pkgs/by-name/sr/src-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "src-cli";
-  version = "8.0.0";
+  version = "8.2.0";
 
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "src-cli";
     rev = version;
-    hash = "sha256-22UlYQxxtInPYgj4rsu07MvusjoW4BoqCW6fbgwQ9Lc=";
+    hash = "sha256-h2DIYniW0J1a8eRhKaBKfyZjOa8/EsKyqSuU0TYgxlA=";
   };
 
-  vendorHash = "sha256-+phJFHid2ytXeLrvGMGTXplDAcN9YEDhRrO9ax/d8R8=";
+  vendorHash = "sha256-glwV5kJQ2xB1WSUZ5DEfdEWByr5BHJBLxxP8w17hReo=";
 
   subPackages = [
     "cmd/src"
