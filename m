From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rops: 0.1.6 -> 0.1.7
Date: Sun, 15 Feb 2026 18:29:23 +0000
Message-ID: <490776.patch.522555289539@nixpkgs.nixlore.dev>
In-Reply-To: <490776@nixpkgs.nixlore.dev>
References: <490776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490776/commits/5225552895393063aceede239ddb1a4d1870f3b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rops/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rops/package.nix b/pkgs/by-name/ro/rops/package.nix
index fee2c4abcd4c..c11dc7f36e08 100644
--- a/pkgs/by-name/ro/rops/package.nix
+++ b/pkgs/by-name/ro/rops/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rops";
-  version = "0.1.6";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "gibbz00";
     repo = "rops";
     tag = finalAttrs.version;
-    hash = "sha256-Nqtwc9QSafvr0N8G6LKZBG4pZHzut3t85qwgVAw59iU=";
+    hash = "sha256-f5TSDBUq7c6/zvAcPvriQegI15v0LtAR6scwsCEHStE=";
   };
 
-  cargoHash = "sha256-EaelxmE53oKsWts9oK3LsK3uA8Vy3XbGUC1vKKBe37I=";
+  cargoHash = "sha256-cSxPt4TQULewx9UdbDHP8YS+EY2C+pRBP8k3AmfcueM=";
 
   # will true when tests is fixed from source.
   doCheck = false;
