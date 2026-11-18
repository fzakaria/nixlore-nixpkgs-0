From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stremio-linux-shell: 1.2.3 -> 1.3.0
Date: Wed, 18 Nov 2026 11:18:49 +0000
Message-ID: <589887.patch.51e103be12cd@nixpkgs.nixlore.dev>
In-Reply-To: <589887@nixpkgs.nixlore.dev>
References: <589887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589887/commits/51e103be12cdd94c2af4956e311b66e84af4fb4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream deleted the `v1.2.3` tag.

Old rev: https://github.com/Stremio/stremio-linux-shell/commit/999dce975f09c2ffc77d711efc4fc1ee21e6a062
Diff: https://github.com/Stremio/stremio-linux-shell/compare/999dce975f09c2ffc77d711efc4fc1ee21e6a062..v1.3.0
Upstream issue: https://github.com/Stremio/stremio-linux-shell/issues/194

(cherry picked from commit 1970dc1b9a9d422769ba1d0f71a3d4e3d9e76436)
---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index d3ff71d29b53..45a1b706f004 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -27,7 +27,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
-  version = "1.2.3";
+  version = "1.3.0";
 
   __structuredAttrs = true;
 
@@ -35,10 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Stremio";
     repo = "stremio-linux-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4P+3dLug5o0UNYkOJfiEKo79LEwwyVVNxpYxTvfqaXo=";
+    hash = "sha256-+LVpDLb5hhOvwluuywQXTm9IH79+bgOAsFd/oZZsdAg=";
   };
 
-  cargoHash = "sha256-xz/k4E/SABRic89b7Nx56Cy5HZRoj9tOpuS7aJypPKU=";
+  cargoHash = "sha256-LA9nfAG4dROlfvjYvkyQZap5L/HVVq/Kvl/0D8NvNzI=";
 
   patches = [
     ./out-path.patch
