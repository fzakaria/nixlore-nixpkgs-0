From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 2.6.5 -> 2.6.7
Date: Mon, 30 Nov 2026 06:28:14 +0000
Message-ID: <595408.patch.ba198e6b7ad8@nixpkgs.nixlore.dev>
In-Reply-To: <595408@nixpkgs.nixlore.dev>
References: <595408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595408/commits/ba198e6b7ad845f368176a6c7d046446402bde51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index f21aaae0651d..6a8360552b1a 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "2.6.5";
+  version = "2.6.7";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8hFkMycHklfFZEdEzqxAt63ajQ8Wk5dusC65bpiNxbw=";
+    hash = "sha256-GVrf3+tCMBNriMBtYpA8TS7dNDvQB5PLjHO/ZqHSCUY=";
   };
 
-  cargoHash = "sha256-UqyfHdHN4i7Cuw1bN2BH8mQh3TAdl4JN9pP4q2EiNcQ=";
+  cargoHash = "sha256-lz4afjYvvR1JAQXQn3xMw3vO5foO44zGRuW7gtwcvko=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
