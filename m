From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timelimit: 1.9.2 -> 1.9.5
Date: Tue, 28 Jul 2026 01:02:30 +0000
Message-ID: <546509.patch.5270a5c2ce5a@nixpkgs.nixlore.dev>
In-Reply-To: <546509@nixpkgs.nixlore.dev>
References: <546509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546509/commits/5270a5c2ce5a584b4f2812af1768bb804b18eea5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timelimit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timelimit/package.nix b/pkgs/by-name/ti/timelimit/package.nix
index f68acb32c985..4c7928fd7876 100644
--- a/pkgs/by-name/ti/timelimit/package.nix
+++ b/pkgs/by-name/ti/timelimit/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timelimit";
-  version = "1.9.2";
+  version = "1.9.5";
 
   src = fetchFromGitLab {
     owner = "timelimit";
     repo = "timelimit";
     rev = "release/${finalAttrs.version}";
-    hash = "sha256-5IEAF8zCKaCVH6BAxjoa/2rrue9pRGBBkFzN57d+g+g=";
+    hash = "sha256-nsjLRRIsDv4QJq73nCjd0r4zQbyaQsriPz/gDWu4K18=";
   };
 
   nativeCheckInputs = [ perl ];
