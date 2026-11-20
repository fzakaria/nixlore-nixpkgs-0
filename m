From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] angie: 1.12.4 -> 1.12.5
Date: Fri, 20 Nov 2026 13:45:44 +0000
Message-ID: <590865.patch.0ae954a379de@nixpkgs.nixlore.dev>
In-Reply-To: <590865@nixpkgs.nixlore.dev>
References: <590865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590865/commits/0ae954a379defb7b2b178d30c07b086efa690322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e2523b5886a860fe095d981f753ca9f6c51106a)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 20a110697198..f6ddb7c0bb7e 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,11 +9,11 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
-  version = "1.12.4";
+  version = "1.12.5";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
-    hash = "sha256-sjbxUq21Q/tuSpTycbhzzcDUjVcPhrG9BENfhYQ/RSc=";
+    hash = "sha256-CTDlaHGYRuyeY7DeBnO7kC5m+3Z55Kxt5JXCf158n5k=";
   };
 
   configureFlags = lib.optionals withAcme [
