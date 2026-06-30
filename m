From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dalfox: 3.1.1 -> 3.1.2
Date: Tue, 30 Jun 2026 08:03:16 +0000
Message-ID: <536930.patch.16c8d7cf3a6b@nixpkgs.nixlore.dev>
In-Reply-To: <536930@nixpkgs.nixlore.dev>
References: <536930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536930/commits/16c8d7cf3a6b4a7a163c64a97db7a236a1218866
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hahwul/dalfox/compare/v3.1.1...v3.1.2

Changelog: https://github.com/hahwul/dalfox/releases/tag/v3.1.2
---
 pkgs/by-name/da/dalfox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dalfox/package.nix b/pkgs/by-name/da/dalfox/package.nix
index d3d0492acfb9..f20c03219d1e 100644
--- a/pkgs/by-name/da/dalfox/package.nix
+++ b/pkgs/by-name/da/dalfox/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dalfox";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "hahwul";
     repo = "dalfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V+5/+UYj9Pd727olIOwXij/XUh2NMzGHQDuupTO9DMk=";
+    hash = "sha256-0amVlnLwwb7YAUbTce9gRmjv3W1FMgc2/XZQKCettTY=";
   };
 
   vendorHash = null;
