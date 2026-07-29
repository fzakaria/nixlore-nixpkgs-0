From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] damon: fix version, use hash
Date: Wed, 29 Jul 2026 01:30:36 +0000
Message-ID: <546908.patch.ea30212327b4@nixpkgs.nixlore.dev>
In-Reply-To: <546908@nixpkgs.nixlore.dev>
References: <546908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546908/commits/ea30212327b4799b7115b55430d83b2c149a79d6
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/damon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/damon/package.nix b/pkgs/by-name/da/damon/package.nix
index 2e59ca9977e0..0244f547bd4b 100644
--- a/pkgs/by-name/da/damon/package.nix
+++ b/pkgs/by-name/da/damon/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule {
   pname = "damon";
-  version = "unstable-2021-10-06";
+  version = "0-unstable-2021-10-06";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "damon";
     rev = "542c79aecc44b1d0500f9cb9b2e13f07db1e2f35";
-    sha256 = "sha256-vg5PISNqk8N2nn7eABm+/7qzePDbKPkvovdZk2sZYsg=";
+    hash = "sha256-vg5PISNqk8N2nn7eABm+/7qzePDbKPkvovdZk2sZYsg=";
   };
 
   vendorHash = "sha256-/ZZxw6qEUJQUz3J0TxUYJECCcX276r74g0N2tV77+8I=";
