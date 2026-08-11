From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32: 0-unstable-2026-02-03 -> 0-unstable-2026-08-07
Date: Tue, 11 Aug 2026 13:24:34 +0000
Message-ID: <551492.patch.a187a1caf023@nixpkgs.nixlore.dev>
In-Reply-To: <551492@nixpkgs.nixlore.dev>
References: <551492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551492/commits/a187a1caf0230f4f7aed33bdec27aaecec6f33b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index ad46cb0fcbf8..5cf0753a8c4e 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2026-02-03";
+  version = "0-unstable-2026-08-07";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "ba6b7bb1d50d7db820ec03d9bbd66404fab5c543";
-    hash = "sha256-hD8j2YahEWLNgeATL7ZPwU0ovjwMSmzYdDYgMHKQLTw=";
+    rev = "ec5824db81817866f70da326d3811bb0f52b3517";
+    hash = "sha256-My0U18snVk18JdV4X9ADebpq0t70k7BaHq5q9Cj4XkE=";
     deepClone = true;
     leaveDotGit = true;
     postFetch = ''
