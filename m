From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] field-monitor: 50.1 -> 51.0
Date: Tue, 22 Sep 2026 12:21:58 +0000
Message-ID: <565826.patch.922f00b54f77@nixpkgs.nixlore.dev>
In-Reply-To: <565826@nixpkgs.nixlore.dev>
References: <565826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565826/commits/922f00b54f77183043e83f992a0f92cf88dcc38c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/field-monitor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
index 64dd5c53b7b9..63316cbaff1b 100644
--- a/pkgs/by-name/fi/field-monitor/package.nix
+++ b/pkgs/by-name/fi/field-monitor/package.nix
@@ -34,7 +34,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "field-monitor";
-  version = "50.1";
+  version = "51.0";
 
   strictDeps = true;
 
@@ -42,12 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "theCapypara";
     repo = "field-monitor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-waMa70oLKvIoljvE+MjWWKVL1Cd0xnasVeB17tfMQW8=";
+    hash = "sha256-A7NDb6kpD1XzP43jbc5DSZ2bKoCWWmtTHFY3okC8PHY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-fsrczFhoIilxgZRH2PVXC67YdkMsIjA6zTfix57TTzo=";
+    hash = "sha256-PLblOFgFJ5CoT9j6OvoQjJZPOVvrveFvWkIFd0LBaiw=";
   };
 
   mesonBuildType = "release";
