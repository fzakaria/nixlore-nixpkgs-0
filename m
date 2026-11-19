From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: 26.07.0-unstable-2026-11-06 -> 26.07.0-unstable-2026-11-18
Date: Thu, 19 Nov 2026 05:12:09 +0000
Message-ID: <590225.patch.2c00beeda4cd@nixpkgs.nixlore.dev>
In-Reply-To: <590225@nixpkgs.nixlore.dev>
References: <590225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590225/commits/2c00beeda4cd544b31a1ca4b2fefaef1297ed130
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 1c024506368e..82ff4956b0e5 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -53,12 +53,12 @@ let
     };
   };
   unstable = {
-    version = "26.07.0-unstable-2026-11-06";
+    version = "26.07.0-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "1b47f9e82a7cad2de292f5ce1e9517fa8c1fc5e2";
-      hash = "sha256-vBdDUI7/d32E55LFw8rKlNcY6bVOYIMGpF7yNQsCCzI=";
+      rev = "f1991b1b0437182b66e710a4da22d8f081c76c95";
+      hash = "sha256-BTM7RAXFZtiGEIVqLZnYckhMYkglf2yr1DhsIWyjdMg=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
