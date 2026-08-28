From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vicinae: 0.27.1 -> 0.27.4
Date: Fri, 28 Aug 2026 23:54:44 +0000
Message-ID: <557555.patch.2a3478038338@nixpkgs.nixlore.dev>
In-Reply-To: <557555@nixpkgs.nixlore.dev>
References: <557555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557555/commits/2a3478038338ee668c84d43c211bc83a3e34accd
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vicinaehq/vicinae/compare/v0.27.1...v0.27.4
Changelog: https://github.com/vicinaehq/vicinae/releases/tag/v0.27.4
---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 12ae930ef175..8b6b52d1bf82 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.27.1";
+  version = "0.27.4";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iCTDb94QUz4mE8IuQOf/27kn4NLBi9A/AN7pRDc5iBE=";
+    hash = "sha256-SCFAyDbNIXcFRGw0nx2yVY47hMSHzMFAQOsUXdJJ6sc=";
   };
 
   apiDeps = fetchNpmDeps {
