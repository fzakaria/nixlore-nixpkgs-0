From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] testkube: 2.5.4 -> 2.5.7
Date: Fri, 16 Jan 2026 15:21:28 +0000
Message-ID: <480726.patch.1a6d04a4bdfe@nixpkgs.nixlore.dev>
In-Reply-To: <480726@nixpkgs.nixlore.dev>
References: <480726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480726/commits/1a6d04a4bdfe6ddbc6d16cca99ca3c5f5d4b9ac9
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 91b9878112ca..d214348835d5 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "testkube";
-  version = "2.5.4";
+  version = "2.5.7";
 
   src = fetchFromGitHub {
     owner = "kubeshop";
     repo = "testkube";
     rev = "${version}";
-    hash = "sha256-B3n9g65VU+7G9YKc3zuT4qX/RJWUvvnbYVrdg2DBUxQ=";
+    hash = "sha256-5Fc/esXmwTMS929k6HXhmzGGlGaCWp/dKQUZm+kIz7M=";
   };
 
   vendorHash = "sha256-e2lyJdD3j87494S6oif2/OnjzRY8AEiLZxd9KeMO7UE=";
