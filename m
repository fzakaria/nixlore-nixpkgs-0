From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: 2.93.0 -> 2.94.1
Date: Thu, 10 Dec 2026 22:06:10 +0000
Message-ID: <600520.patch.4154b57fda74@nixpkgs.nixlore.dev>
In-Reply-To: <600520@nixpkgs.nixlore.dev>
References: <600520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600520/commits/4154b57fda7403a57b3d35522bec8c36e016e50c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index afb1c2ac88ce..f0b6c89b32b0 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.93.0";
+  version = "2.94.1";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     tag = "azure-cli-${version}";
-    hash = "sha256-5pPhppFk3SCGOxcAATH5p23rLuH5j83x/nbHh/Gbr8g=";
+    hash = "sha256-y4oFglykuQruiJGxqZyiQ+q6WO+WQrlCpsR8ZSQ9YFs=";
   };
 
   # put packages that needs to be overridden in the py package scope
