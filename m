From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.manga-reader: 0-unstable-2026-01-16 -> 0-unstable-2026-03-03
Date: Mon, 09 Mar 2026 05:43:18 +0000
Message-ID: <498131.patch.89728363f10b@nixpkgs.nixlore.dev>
In-Reply-To: <498131@nixpkgs.nixlore.dev>
References: <498131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498131/commits/89728363f10b18496e5051c3da3f490a77f91412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/manga-reader.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/manga-reader.nix b/pkgs/by-name/mp/mpv/scripts/manga-reader.nix
index b3d262e78d62..7a892438aed6 100644
--- a/pkgs/by-name/mp/mpv/scripts/manga-reader.nix
+++ b/pkgs/by-name/mp/mpv/scripts/manga-reader.nix
@@ -8,12 +8,12 @@
 buildLua {
   pname = "manga-reader";
 
-  version = "0-unstable-2026-01-16";
+  version = "0-unstable-2026-03-03";
   src = fetchFromGitHub {
     owner = "Dudemanguy";
     repo = "mpv-manga-reader";
-    rev = "a93e03bc837d501760dd38155c8e945d66a3a3ed";
-    hash = "sha256-UG1MRtwljoKi6kct8mDZSHxz9mzQ1qHnqohX7e5nj40=";
+    rev = "2e8c21a82eb5fbe0b6feb64375e396d27bd8d5fa";
+    hash = "sha256-Q6ekBvGsHSiZtO9QYnv5zAoAdkqrcFvmSJQsjVTuwSg=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
