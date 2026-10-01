From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-graph: 0.1.1 -> 0.1.2
Date: Thu, 01 Oct 2026 15:48:58 +0000
Message-ID: <569062.patch.81cbbfc703d8@nixpkgs.nixlore.dev>
In-Reply-To: <569062@nixpkgs.nixlore.dev>
References: <569062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569062/commits/81cbbfc703d8cb196da371b3e80e441bc0af4f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-graph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-graph/package.nix b/pkgs/by-name/ni/nix-graph/package.nix
index 03e3b5c492a1..af63362640c9 100644
--- a/pkgs/by-name/ni/nix-graph/package.nix
+++ b/pkgs/by-name/ni/nix-graph/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "nix-graph";
-  version = "0.1.1";
+  version = "0.1.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AlexAntonik";
     repo = "nix-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXeZzGAZeUh9F4tLZ4wKrJbEuY6XrqWfgnmpYyE0C00=";
+    hash = "sha256-ozENFD/Sus/ntu/cE+SlkvCaQ/sdFhUQfwK2zoldAjU=";
   };
 
   vendorHash = null;
