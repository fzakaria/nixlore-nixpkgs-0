From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nkeys: 0.4.17 -> 0.4.18
Date: Thu, 03 Dec 2026 16:59:37 +0000
Message-ID: <597113.patch.dca4e5394e15@nixpkgs.nixlore.dev>
In-Reply-To: <597113@nixpkgs.nixlore.dev>
References: <597113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597113/commits/dca4e5394e15cce1745f3bdf51364e022c4201a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nk/nkeys/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nk/nkeys/package.nix b/pkgs/by-name/nk/nkeys/package.nix
index 283c30a84c55..fc6da3ade9fb 100644
--- a/pkgs/by-name/nk/nkeys/package.nix
+++ b/pkgs/by-name/nk/nkeys/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "nkeys";
-  version = "0.4.17";
+  version = "0.4.18";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nkeys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBkd9PTmkZn5hBmtPIufFzV0ER32BdofHut1iyxNrL4=";
+    hash = "sha256-eWK8AqvgfSYyOpQuZXtRt+oPZrL/eBKk8YE/AUnnglo=";
   };
 
   vendorHash = "sha256-WszCsYEK0xOuSNI3UxJJLWKus8viVREaNj4xVQY6eBM=";
