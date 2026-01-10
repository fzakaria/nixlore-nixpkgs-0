From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workset: 0.2.1 -> 0.3.0
Date: Sat, 10 Jan 2026 03:32:18 +0000
Message-ID: <478620.patch.885af7691eb1@nixpkgs.nixlore.dev>
In-Reply-To: <478620@nixpkgs.nixlore.dev>
References: <478620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478620/commits/885af7691eb155739cce7e380da6d2d0173ab16d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workset/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
index 78f18ad21b8b..ed5b10b1dac1 100644
--- a/pkgs/by-name/wo/workset/package.nix
+++ b/pkgs/by-name/wo/workset/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "workset";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "fossable";
     repo = "workset";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aLSpgxTnyloMbCAIf2Uk9w0niJcJ2XZvcIl+T8Dq40U=";
+    hash = "sha256-Ryi5zLlOVNVtHhMZ5PglNFKVrrSlrcj3TOoeHKjGAic=";
   };
 
-  cargoHash = "sha256-5bOWtKpC4ZtU5gMvwErd7Xqy+awjp7QlnQIFQ+eHGoA=";
+  cargoHash = "sha256-VJ1vXEZkOYUGba8hfgdlNpT0QAvHDPdR+TNhDNprKNk=";
 
   nativeBuildInputs = [ pkg-config ];
 
