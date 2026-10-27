From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsukimi: 26.9.2 -> 26.10.1
Date: Tue, 27 Oct 2026 10:16:45 +0000
Message-ID: <579612.patch.cfa3897f548a@nixpkgs.nixlore.dev>
In-Reply-To: <579612@nixpkgs.nixlore.dev>
References: <579612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579612/commits/cfa3897f548aad9e96982ec0848d25165dbc59aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsukimi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
index 084bff1941ad..700a5b1717b5 100644
--- a/pkgs/by-name/ts/tsukimi/package.nix
+++ b/pkgs/by-name/ts/tsukimi/package.nix
@@ -27,18 +27,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsukimi";
-  version = "26.9.2";
+  version = "26.10.1";
 
   src = fetchFromGitHub {
     owner = "tsukinaha";
     repo = "tsukimi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qlkXQxae8rhDgIJk60NzD6yk6b71S8jTGuChcnW9VuM=";
+    hash = "sha256-j5qiZ4v0TTwEu8l112O9sAXGo9LDaWnzRkte+IHo+50=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Phwn2qBPVaGEyzaBHIg9vq8LEFI0DsSUWkHrpimjy30=";
+    hash = "sha256-ukE/5/jFP7sR5WaWg3zYMPyA3/4IKaUfVYpmfhqAFkk=";
   };
 
   nativeBuildInputs = [
