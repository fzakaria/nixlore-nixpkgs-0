From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] secretspec: 0.18.0 -> 0.19.0
Date: Tue, 11 Aug 2026 22:51:31 +0000
Message-ID: <551659.patch.f4b7678b6c85@nixpkgs.nixlore.dev>
In-Reply-To: <551659@nixpkgs.nixlore.dev>
References: <551659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551659/commits/f4b7678b6c854ed6289892c18865fbca0ef87190
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index 1ef2a428b36f..fcea19e16fc0 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -11,14 +11,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "secretspec";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-4N567/oDMgV81zlusn7TFQcDyWATvpoq879ZL/pzbuU=";
+    hash = "sha256-tpzmzChyyYogebNZZi3LT61MO1HKZW8ln+21CwlqW8M=";
   };
 
-  cargoHash = "sha256-oMoRoKXjaCOER2KvKnLmSh9nKeYErh54IlQPFLHW8sE=";
+  cargoHash = "sha256-VO05AAjBqNVowY2AsyF2W1k4sXWJxOw1U0krs13JS28=";
 
   postPatch = ''
     mkdir -p ../tests/fixtures
