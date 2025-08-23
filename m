From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cat9: 0-unstable-2024-06-17 -> 0-unstable-2025-08-17
Date: Sat, 23 Aug 2025 18:59:19 +0000
Message-ID: <436263.patch.14cf8de0a024@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263/commits/14cf8de0a024601ef30a0df266960bd7e8b9b998
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cat9/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cat9/package.nix b/pkgs/by-name/ca/cat9/package.nix
index 293de88569c2..8e5e444310b3 100644
--- a/pkgs/by-name/ca/cat9/package.nix
+++ b/pkgs/by-name/ca/cat9/package.nix
@@ -1,18 +1,17 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchfossil,
   stdenvNoCC,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cat9";
-  version = "0-unstable-2024-06-17";
+  version = "0-unstable-2025-08-17";
 
-  src = fetchFromGitHub {
-    owner = "letoram";
-    repo = "cat9";
-    rev = "f00e8791c1826065d4a93ace12e55ab5732d17a7";
-    hash = "sha256-xFw6r7SQK0T5j7hVK3U39U2Q/qZow6Ad/R0Cl6nqUQw=";
+  src = fetchfossil {
+    url = "https://chiselapp.com/user/letoram/repository/cat9";
+    rev = "459b0141c2e0f2b0d085952f618accb3a9cf455e8714be39f144b1c9dfa1b8b6";
+    hash = "sha256-w+EOl49Cc6I+/i3TSNpbKjT9a2gXbop0YEu/eRckV+M=";
   };
 
   dontConfigure = true;
