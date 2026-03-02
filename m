From: "anddani" <andredanielsson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] magi: 0.1.0 -> 0.9.0
Date: Mon, 02 Mar 2026 23:56:06 +0000
Message-ID: <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
In-Reply-To: <496017@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017/commits/22edb159e7acedbd4bc6f42d7e82e283e9095c96
X-GitHub-Login: anddani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
index 8d2d8fe92bbe..c255260fe546 100644
--- a/pkgs/by-name/ma/magi/package.nix
+++ b/pkgs/by-name/ma/magi/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "magi";
-  version = "0.1.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "anddani";
     repo = "magi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3hJL2ewKEH5w5G4FOvXKjo9jXGQW3rQ14cEBE9+Rtzs=";
+    hash = "sha256-DflZiEdwd+WcMCfiYmwt/b5gujK0I+TTsdVEv3Ll7kM=";
   };
 
-  cargoHash = "sha256-vuLXA0W5MP9hylCb6nhml6EdC8WoFhjDQHJE18F+Mfo=";
+  cargoHash = "sha256-643nTZziD7Arr2MuL06Q6ZhTOFZb4zcBY5yKz2sVW68=";
 
   nativeBuildInputs = [ pkg-config ];
   nativeCheckInputs = [ git ];
