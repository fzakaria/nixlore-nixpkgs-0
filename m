From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixl: 1.5.1 -> 1.5.2
Date: Sun, 01 Nov 2026 12:04:52 +0000
Message-ID: <581728.patch.afddadc8d386@nixpkgs.nixlore.dev>
In-Reply-To: <581728@nixpkgs.nixlore.dev>
References: <581728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581728/commits/afddadc8d38645932084d74dbbb1e4aeb963f361
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ai-dynamo/nixl/compare/v1.5.1...v1.5.2

Changelog: https://github.com/ai-dynamo/nixl/releases/tag/v1.5.2
---
 pkgs/by-name/ni/nixl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index 4f5c5576a435..04405d8555cd 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -37,7 +37,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "nixl";
-  version = "1.5.1";
+  version = "1.5.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -46,7 +46,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ai-dynamo";
     repo = "nixl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tk8OpbBac8UCZZV8dRNClXNOvemjtE3MuBwwZlo7Xek=";
+    hash = "sha256-SUZm9CtmDgzJA8DoFtyGKkM4nho0gYYoqBH6x6jR97o=";
   };
 
   postPatch =
