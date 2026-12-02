From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-runner: 13.2.2 -> 13.3.0
Date: Wed, 02 Dec 2026 03:44:04 +0000
Message-ID: <596404.patch.bc43024ad0cb@nixpkgs.nixlore.dev>
In-Reply-To: <596404@nixpkgs.nixlore.dev>
References: <596404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596404/commits/bc43024ad0cb87212b6c1ebca3e8f133fd0551d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 2b44144ecc70..8df248b71303 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -29,17 +29,17 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "forgejo-runner";
-  version = "13.2.2";
+  version = "13.3.0";
 
   src = fetchFromGitea {
     domain = "code.forgejo.org";
     owner = "forgejo";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Px2sTJ9hTvShviLoQbmAtpMx1zSOWC1XeVagNg4fWiY=";
+    hash = "sha256-9mJwHx8YIAvEeOfJ+9JMxqXvp6uVDkd0vGXWzwSk64U=";
   };
 
-  vendorHash = "sha256-6ao0x5rPZmyrvvGVLTSTjtrV3UbTqeUeV0OpHDqriHc=";
+  vendorHash = "sha256-MEeF8pLcJ3RS5qYkTFb2REzNhKEsTMmZ9Bv9D4wNM/Y=";
 
   nativeBuildInputs = [ makeWrapper ];
 
