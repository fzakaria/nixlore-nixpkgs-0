From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rang: 3.2 -> 3.3 https://github.com/agauniyal/rang/releases/tag/v3.3
Date: Thu, 18 Jun 2026 01:10:25 +0000
Message-ID: <532840.patch.e8330e521e7a@nixpkgs.nixlore.dev>
In-Reply-To: <532840@nixpkgs.nixlore.dev>
References: <532840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532840/commits/e8330e521e7aea8f08011b48ca54a58b8190232d
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rang/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/rang/package.nix b/pkgs/by-name/ra/rang/package.nix
index d9776e7e4a6d..8ceefe8edf96 100644
--- a/pkgs/by-name/ra/rang/package.nix
+++ b/pkgs/by-name/ra/rang/package.nix
@@ -7,20 +7,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rang";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "agauniyal";
     repo = "rang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NK7jB5ijcu9OObmfLgiWxlJi4cVAhr7p6m9HKf+5TnQ=";
+    hash = "sha256-YJn9SnTBAJ/lPhBRjIlFgRRageeX3wximuAvbXyhgfg=";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   nativeBuildInputs = [ cmake ];
 
   meta = {
