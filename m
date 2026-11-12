From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-glob: 10.3.3 -> 15.0.0
Date: Thu, 12 Nov 2026 14:04:57 +0000
Message-ID: <587207.patch.e43a875a14dd@nixpkgs.nixlore.dev>
In-Reply-To: <587207@nixpkgs.nixlore.dev>
References: <587207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587207/commits/e43a875a14dd30af0872e4486594959e7b75c452
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-glob/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-glob/package.nix b/pkgs/by-name/no/node-glob/package.nix
index fb26994e1aff..b1d5177aaece 100644
--- a/pkgs/by-name/no/node-glob/package.nix
+++ b/pkgs/by-name/no/node-glob/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "glob";
-  version = "10.3.3";
+  version = "15.0.0";
 
   src = fetchFromGitHub {
     owner = "isaacs";
     repo = "node-glob";
     rev = "v${version}";
-    hash = "sha256-oLlNhQOnu/hlKjNWa5vjqslz1EarZJOpUEXUB+vGQvc=";
+    hash = "sha256-WMMZZHSI3O8aviKvqZcYO5E/L+sFYeDHVf58kccW4e8=";
   };
 
-  npmDepsHash = "sha256-78oODw+CBCk5JRJbDqLqVmzTVImP7Z7o6jRIimDxZDQ=";
+  npmDepsHash = "sha256-MzcjYeqDscGav3FVehzjM6nWKrcWOT4b4zCo5yCn4Js=";
 
   dontNpmBuild = true;
 
