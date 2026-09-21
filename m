From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-graph: 0.0.6 -> 0.1.1
Date: Mon, 21 Sep 2026 13:51:01 +0000
Message-ID: <565557.patch.80818806c408@nixpkgs.nixlore.dev>
In-Reply-To: <565557@nixpkgs.nixlore.dev>
References: <565557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565557/commits/80818806c408fa90bc4bbe5e55df82e2ff7066b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-graph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-graph/package.nix b/pkgs/by-name/ni/nix-graph/package.nix
index 43af6d18349a..03e3b5c492a1 100644
--- a/pkgs/by-name/ni/nix-graph/package.nix
+++ b/pkgs/by-name/ni/nix-graph/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "nix-graph";
-  version = "0.0.6";
+  version = "0.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AlexAntonik";
     repo = "nix-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YyXtVTBExTTOMv1eqYlhzbAhPqkdHKqO3f7y9C/Sq9k=";
+    hash = "sha256-gXeZzGAZeUh9F4tLZ4wKrJbEuY6XrqWfgnmpYyE0C00=";
   };
 
   vendorHash = null;
