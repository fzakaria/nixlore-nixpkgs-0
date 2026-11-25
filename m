From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: 2.14.2 -> 2.14.3
Date: Wed, 25 Nov 2026 08:09:33 +0000
Message-ID: <592918.patch.d3a3253067e2@nixpkgs.nixlore.dev>
In-Reply-To: <592918@nixpkgs.nixlore.dev>
References: <592918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592918/commits/d3a3253067e2299d107c26db87961fcb27dd43d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index 6c40829fa740..07e351401e3c 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mongosh";
-  version = "2.14.2";
+  version = "2.14.3";
 
   src = fetchFromGitHub {
     owner = "mongodb-js";
     repo = "mongosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GQNdXGuavDWxUkm6/Xh/jBTF8ZR4PT/eJ6G5UtZQstY=";
+    hash = "sha256-R0Sg/eTvGerplP13+O4vc81ShYBHk9/4EZNW37HtIPk=";
   };
 
-  npmDepsHash = "sha256-MRUetL7rpO7nGzdp1yVTkUo20R5D6fMxv+WvdCaslok=";
+  npmDepsHash = "sha256-+qiUNZLPu34/4wDTA6DEMtNOYxWCN3k+DMcitu+XdT0=";
 
   postPatch = ''
     # Disable telemetry by default; users can still opt in via enableTelemetry().
