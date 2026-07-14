From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-mcp-server: 1.0.0-unstable-2026-06-09 -> 1.0.0-unstable-2026-07-15
Date: Tue, 14 Jul 2026 15:27:52 +0000
Message-ID: <541840.patch.e8127dd752cc@nixpkgs.nixlore.dev>
In-Reply-To: <541840@nixpkgs.nixlore.dev>
References: <541840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541840/commits/e8127dd752cccd08a5c7348b826d484021cc2752
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu-mcp-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
index 3d1b3463daeb..e074cd4361a6 100644
--- a/pkgs/by-name/op/opentofu-mcp-server/package.nix
+++ b/pkgs/by-name/op/opentofu-mcp-server/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentofu-mcp-server";
-  version = "1.0.0-unstable-2026-06-09";
+  version = "1.0.0-unstable-2026-07-15";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,15 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "opentofu";
     repo = "opentofu-mcp-server";
-    rev = "59ee379fff12389a25e75dc26768f8602e505a91";
-    hash = "sha256-pPeqlJ/M7ylD7bniVbw/HqsFkZywHISmzpqsQG0VhoU=";
+    rev = "ad9e50780d8ae56ee9a71ddea5f3f8c8f2da1020";
+    hash = "sha256-bp1tY4ggHVSVFcU+b/TlWBHhjmrf32Q3a86GWgvkFOk=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 4;
     pnpm = pnpm_10;
-    hash = "sha256-N9+sbSsae1wOmHkOQ1+Km97w7T+BLuZKdskWZs8c4kw=";
+    hash = "sha256-7GEO4Mzxo7k7LXtCaLzF++4iEvc1kFw6uF9LywfPcdo=";
   };
 
   nativeBuildInputs = [
