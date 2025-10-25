From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcp6c: 0-unstable-2025-10-17 -> 0-unstable-2025-10-21
Date: Sat, 25 Oct 2025 12:08:52 +0000
Message-ID: <455518.patch.e059a98bd44d@nixpkgs.nixlore.dev>
In-Reply-To: <455518@nixpkgs.nixlore.dev>
References: <455518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455518/commits/e059a98bd44d58a18c21444359115a5e1935c6d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcp6c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
index c156d412dbbd..fa6b0f113122 100644
--- a/pkgs/by-name/od/odhcp6c/package.nix
+++ b/pkgs/by-name/od/odhcp6c/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "odhcp6c";
-  version = "0-unstable-2025-10-17";
+  version = "0-unstable-2025-10-21";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcp6c.git";
-    rev = "d7afeea2b9650c64fcf915cbb3369577247b96ed";
-    hash = "sha256-6L/yY8u5JBw1oywj2pg+0rW2397KBNAejrg5VKpYxLw=";
+    rev = "77e1ae21e67f81840024ffe5bb7cf69a8fb0d2f0";
+    hash = "sha256-aOW0rOGd4YwnfXjsUj6HHy8zf0FJYFjsKMWJ5yhUl5g=";
   };
 
   nativeBuildInputs = [ cmake ];
