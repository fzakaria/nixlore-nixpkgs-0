From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.9-unstable-2026-08-19 -> 11.9-unstable-2026-10-23
Date: Tue, 03 Nov 2026 17:47:09 +0000
Message-ID: <582763.patch.3e3d38c7989e@nixpkgs.nixlore.dev>
In-Reply-To: <582763@nixpkgs.nixlore.dev>
References: <582763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582763/commits/3e3d38c7989e27dda2b090109a30e08268a48485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 0e32e9da96bb..4e8221e0fc2e 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.9-unstable-2026-08-19";
+  version = "11.9-unstable-2026-10-23";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "b884eafa5be1b4f8620881e0db7c47696438be28";
-    hash = "sha256-8bVRO+KYsLe50WW7jBAmWLEHNUQfT/RDI+frcgOADy8=";
+    rev = "1de0e882c54e774651376b3b56b5f0f5a9e5aaa0";
+    hash = "sha256-3LXzUrM71/hJDN6bWUHWNab+YvZKbO4OALvS7knvGqQ=";
   };
 
   buildInputs =
