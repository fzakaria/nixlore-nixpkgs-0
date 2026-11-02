From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: 1.15.0 -> 1.16.0
Date: Mon, 02 Nov 2026 21:13:45 +0000
Message-ID: <582416.patch.2d86a0e7ebc6@nixpkgs.nixlore.dev>
In-Reply-To: <582416@nixpkgs.nixlore.dev>
References: <582416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582416/commits/2d86a0e7ebc65d0a725b7d2f8b491cd649c6b19f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Mic92/niks3/releases/tag/v1.16.0
---
 pkgs/by-name/ni/niks3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index cc5acb4ff1d5..49ff2a844d5e 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
-  version = "1.15.0";
+  version = "1.16.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "niks3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w2WpjabRT4UeEFKN8r0gm5JHQPZFI4mB3y/fW9t/ve0=";
+    hash = "sha256-tTcoDWiraSB1FlnYlhdBv9ZylcGhGTiU1lbi5OZN5Gw=";
   };
 
-  vendorHash = "sha256-9vV4LoOGg0OToRRvMjEnEqxYwiMZobofcxOMIgQJXug=";
+  vendorHash = "sha256-MVhJSRZhyRJO1a+bqv4O6LZtR7JxIay7SW+AnUjdUuE=";
 
   subPackages = [
     "cmd/niks3"
