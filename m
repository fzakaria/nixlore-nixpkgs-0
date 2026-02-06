From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: 0-unstable-2025-08-22 -> unstable-2026-01-27
Date: Fri, 06 Feb 2026 12:36:04 +0000
Message-ID: <487606.patch.d4b0493916e7@nixpkgs.nixlore.dev>
In-Reply-To: <487606@nixpkgs.nixlore.dev>
References: <487606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487606/commits/d4b0493916e7c4caf4df94da5a1feb1e600698fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index e8148aa18a5c..b7214742f7a3 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "0-unstable-2025-08-22";
+  version = "unstable-2026-01-27";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "e9bf26f78e1f5792";
-    hash = "sha256-Q16tqhnPzYrFkrHTC8NBrdpsbrpjPUkdxLwmyYqUHZo=";
+    rev = "7758535a137da507";
+    hash = "sha256-9yszcoYpbM9/KDn7zpWgDINZF6azkQVxwlOw7BvRo+4=";
   };
 
   buildInputs = [ openssl ];
