From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] peacock: 8.8.1 -> 8.9.0
Date: Tue, 24 Nov 2026 11:45:05 +0000
Message-ID: <592535.patch.4058e0bac41f@nixpkgs.nixlore.dev>
In-Reply-To: <592535@nixpkgs.nixlore.dev>
References: <592535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592535/commits/4058e0bac41f2c7038eb35a8261d9e57f4a11f54
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thepeacockproject/Peacock/compare/v8.8.1...v8.9.0

Changelog: https://github.com/thepeacockproject/Peacock/releases/tag/v8.9.0
(cherry picked from commit 1f32b31b91cd6782a9e2b4d3ecb187d7d9c945a9)
---
 pkgs/by-name/pe/peacock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peacock/package.nix b/pkgs/by-name/pe/peacock/package.nix
index 74184e9b0ae4..144c875e3b16 100644
--- a/pkgs/by-name/pe/peacock/package.nix
+++ b/pkgs/by-name/pe/peacock/package.nix
@@ -13,13 +13,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "peacock";
-  version = "8.8.1";
+  version = "8.9.0";
 
   src = fetchFromGitHub {
     owner = "thepeacockproject";
     repo = "Peacock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OeROaz2Uvg3nsB0R9Ojo65a+zhnw/QmYaagcBrnIdIk=";
+    hash = "sha256-uVK9ABA5JoDU9Cmtjo2ZqIRwMvhZdDgdmkIpily/wk8=";
   };
 
   patches = [
