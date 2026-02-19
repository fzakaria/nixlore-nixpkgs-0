From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2026-02-07 -> 0-unstable-2026-02-14
Date: Thu, 19 Feb 2026 07:32:13 +0000
Message-ID: <492000.patch.c281eab88846@nixpkgs.nixlore.dev>
In-Reply-To: <492000@nixpkgs.nixlore.dev>
References: <492000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492000/commits/c281eab888462201e8221190c20753112b6e984b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index 883dc08e0327..4e22779e54c0 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2026-02-07";
+  version = "0-unstable-2026-02-14";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "96c2dda4c62cecbb640baddc4b0db5752a184dd0";
-    hash = "sha256-ITn8YNofWqVTMT3bNl2d9c48wwN+jQJsM1J4Fs5s8s8=";
+    rev = "2425228865293425ab9c8a511772e22be6e7f4ee";
+    hash = "sha256-fG9lWG9nsr5piZDQUqC02DL9lkR6Agza/H6/wFHtkes=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
