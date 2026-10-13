From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lixPackageSets.lix_2_94.lix: 2.94.2 -> 2.94.3
Date: Tue, 13 Oct 2026 14:28:33 +0000
Message-ID: <573612.patch.6949890cba25@nixpkgs.nixlore.dev>
In-Reply-To: <573612@nixpkgs.nixlore.dev>
References: <573612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573612/commits/6949890cba25c5130b54bcd1555a2548fbeefcde
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lix.systems/blog/2026-10-13-lix-cves/
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index b5ae38f161d3..1e9255e31206 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -185,14 +185,14 @@ lib.makeExtensible (
       attrName = "lix_2_94";
 
       lix-args = rec {
-        version = "2.94.2";
+        version = "2.94.3";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
           rev = version;
-          hash = "sha256-Nmqsl/YCnBW5U3TUfFWHGVUbyS2/Ll655BAE3qZilC4=";
+          hash = "sha256-fcKSUzRV1++m23C7nW3bjLlvwYs7hkIla2m11RsQ3/M=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
