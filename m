From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: 0.8.35 -> 0.8.36
Date: Tue, 29 Sep 2026 22:26:42 +0000
Message-ID: <568406.patch.3afdc8e0f49f@nixpkgs.nixlore.dev>
In-Reply-To: <568406@nixpkgs.nixlore.dev>
References: <568406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568406/commits/3afdc8e0f49f669ff25f097a87e69e10a741ae76
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AravisProject/aravis/releases/tag/0.8.36
---
 pkgs/by-name/ar/aravis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index 82ea3b737c74..bf99f9f5ea33 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -30,13 +30,13 @@ assert enableViewer -> wrapGAppsHook3 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aravis";
-  version = "0.8.35";
+  version = "0.8.36";
 
   src = fetchFromGitHub {
     owner = "AravisProject";
     repo = "aravis";
     tag = finalAttrs.version;
-    hash = "sha256-RRIYZHtljZ44s1kmmUI1KMx92+PLLI/eCJRs4m0+egg=";
+    hash = "sha256-4t3uGTE+Y8kPOmpl13B0ZixllRzNh9w1Bg7DfAqCg+Y=";
   };
 
   outputs = [
