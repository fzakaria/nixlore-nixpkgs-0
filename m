From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sort-derives: 0.13.0 -> 0.14.0
Date: Sun, 11 Oct 2026 02:52:57 +0000
Message-ID: <572670.patch.9f60fbaef92e@nixpkgs.nixlore.dev>
In-Reply-To: <572670@nixpkgs.nixlore.dev>
References: <572670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572670/commits/9f60fbaef92e43c704d8b9d689c28d7137be02f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sort-derives/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-sort-derives/package.nix b/pkgs/by-name/ca/cargo-sort-derives/package.nix
index 59e64b6c92aa..a11702ffd9a7 100644
--- a/pkgs/by-name/ca/cargo-sort-derives/package.nix
+++ b/pkgs/by-name/ca/cargo-sort-derives/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-sort-derives";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "cargo-sort-derives";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o92jmQ+AYZIadVUMqsZdAq7x1Y4HneWx3RYEVKTVJyM=";
+    hash = "sha256-AOoltabANFWxaI0jeAR+XNk4qn6y2UujGWNFbNakfoo=";
   };
 
-  cargoHash = "sha256-DPjwCzP7nsqJjsERHO3YMUEXbU7TjUTZc8Jo1R9XThg=";
+  cargoHash = "sha256-Mwgscv6VrrVBArV05V+xGmaWuWqvr3kG8QZYO5S+vOE=";
 
   meta = {
     description = "Cargo subcommand to sort derive attributes";
