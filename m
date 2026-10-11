From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] edgetx: 2.12.4 -> 2.12.5
Date: Sun, 11 Oct 2026 14:16:21 +0000
Message-ID: <572827.patch.f64c7b768f51@nixpkgs.nixlore.dev>
In-Reply-To: <572827@nixpkgs.nixlore.dev>
References: <572827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572827/commits/f64c7b768f5128664869235d304c1751151faa50
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/EdgeTX/edgetx/releases/tag/v2.12.5.
There are 4 new targets: t15h7, t18h7, v15 and h17.
---
 pkgs/by-name/ed/edgetx/package.nix | 4 ++--
 pkgs/by-name/ed/edgetx/targets.nix | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 4ffb7e966c71..7dcfd925b76f 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -50,14 +50,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edgetx";
-  version = "2.12.4";
+  version = "2.12.5";
 
   src = fetchFromGitHub {
     owner = "EdgeTX";
     repo = "edgetx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-0YqjhUE1QoFXikvBocgqzqzk+oiUh5zzGt3EP6rDKVI=";
+    hash = "sha256-LTvqy9J7isSyyqxUTiy3zxnWl3hgbQDTgVHCz/35l5Y=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ed/edgetx/targets.nix b/pkgs/by-name/ed/edgetx/targets.nix
index da27f66f8531..a44b716d3fa5 100644
--- a/pkgs/by-name/ed/edgetx/targets.nix
+++ b/pkgs/by-name/ed/edgetx/targets.nix
@@ -39,6 +39,8 @@
   "t16"
   "t18"
   "t15pro"
+  "t15h7"
+  "t18h7"
   "t22"
   "tx15"
   "gx15"
@@ -48,6 +50,7 @@
   "v12"
   "v14"
   "v14lcd"
+  "v15"
   "v16"
   "nv14"
   "el18"
@@ -58,4 +61,5 @@
   "st16"
   "c14"
   "pa01"
+  "h17"
 ]
