From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-graph: 0.1.2 -> 0.1.3
Date: Mon, 26 Oct 2026 20:04:19 +0000
Message-ID: <579369.patch.5e5a196ae664@nixpkgs.nixlore.dev>
In-Reply-To: <579369@nixpkgs.nixlore.dev>
References: <579369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579369/commits/5e5a196ae6640b04fc4d1021476a90dfb918280e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-graph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-graph/package.nix b/pkgs/by-name/ni/nix-graph/package.nix
index af63362640c9..7be01d39f066 100644
--- a/pkgs/by-name/ni/nix-graph/package.nix
+++ b/pkgs/by-name/ni/nix-graph/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "nix-graph";
-  version = "0.1.2";
+  version = "0.1.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AlexAntonik";
     repo = "nix-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ozENFD/Sus/ntu/cE+SlkvCaQ/sdFhUQfwK2zoldAjU=";
+    hash = "sha256-FcffE4t+coDvsVDEu4SMfKP903I1UhWBDfvooJGY0vM=";
   };
 
   vendorHash = null;
