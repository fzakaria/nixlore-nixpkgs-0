From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-mcp-server: 1.0.0-unstable-2026-07-15 -> 1.0.0-unstable-2026-09-04
Date: Tue, 08 Sep 2026 13:53:47 +0000
Message-ID: <561272.patch.e1c1876d471b@nixpkgs.nixlore.dev>
In-Reply-To: <561272@nixpkgs.nixlore.dev>
References: <561272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561272/commits/e1c1876d471b685453daf34f03d91ae39124765d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
index e074cd4361a6..471e4bfa8ab6 100644
--- a/pkgs/by-name/op/opentofu-mcp-server/package.nix
+++ b/pkgs/by-name/op/opentofu-mcp-server/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentofu-mcp-server";
-  version = "1.0.0-unstable-2026-07-15";
+  version = "1.0.0-unstable-2026-09-04";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "opentofu";
     repo = "opentofu-mcp-server";
-    rev = "ad9e50780d8ae56ee9a71ddea5f3f8c8f2da1020";
-    hash = "sha256-bp1tY4ggHVSVFcU+b/TlWBHhjmrf32Q3a86GWgvkFOk=";
+    rev = "2ab816e75f0176fc764b67b12c9fd61cadd45d3b";
+    hash = "sha256-sar4OB4FS47zzfF2zn5sWsSDWavWCDRzCAnCQnRtpzI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
