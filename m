From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.yaml: 2.2.5 -> 2.3.0
Date: Fri, 16 Oct 2026 18:46:08 +0000
Message-ID: <574935.patch.1985d8150f3d@nixpkgs.nixlore.dev>
In-Reply-To: <574935@nixpkgs.nixlore.dev>
References: <574935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574935/commits/1985d8150f3da19dbfa4979128ae57572450616a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/yaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/yaml/default.nix b/pkgs/development/php-packages/yaml/default.nix
index 9cf8d2bb97c5..27e82d763706 100644
--- a/pkgs/development/php-packages/yaml/default.nix
+++ b/pkgs/development/php-packages/yaml/default.nix
@@ -8,8 +8,8 @@
 buildPecl {
   pname = "yaml";
 
-  version = "2.2.5";
-  sha256 = "sha256-DHUbSJdJ+/AgcdWwxr/rJsS4Y8Zo74lxHs+VBzkb33E=";
+  version = "2.3.0";
+  sha256 = "sha256-vIQEgHo6TciWsxCvIaf4BjqiOEJP938n62/6iLWHS4o=";
 
   configureFlags = [ "--with-yaml=${libyaml.dev}" ];
 
