From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] akkoma: 3.19.0 -> 3.20.1
Date: Thu, 19 Nov 2026 10:10:46 +0000
Message-ID: <590317.patch.d26d6e9e7d53@nixpkgs.nixlore.dev>
In-Reply-To: <590317@nixpkgs.nixlore.dev>
References: <590317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590317/commits/d26d6e9e7d532e8f6023095a9143d3fe100d712a
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index a08be6dcbe05..d446b0d8ea09 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -20,14 +20,14 @@ let
 in
 beamPackages.mixRelease (finalAttrs: {
   pname = "akkoma";
-  version = "3.19.0";
+  version = "3.20.1";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ASLnsmuWpfQKwpNNLUgI32Gdn/j+jUW5IBLlT8RUmcE=";
+    hash = "sha256-wdmEIhP4CzJQYH4UwUiQTEK4B8gPpkxYNMgCsKRGeZo=";
 
     # upstream repository archive fetching is broken
     forceFetchGit = true;
@@ -39,7 +39,7 @@ beamPackages.mixRelease (finalAttrs: {
   mixFodDeps = beamPackages.fetchMixDeps {
     pname = "mix-deps-akkoma";
     inherit (finalAttrs) src version;
-    hash = "sha256-O9A7XuQSSczGMcLMc6Fk0eh7PkjQ6sYJKSwdqoEPJJI=";
+    hash = "sha256-WokBShyLH09/2Xn4sgIrRrqLMasyUe113WFvCSkEOp0=";
 
     postInstall = ''
       substituteInPlace "$out/http_signatures/mix.exs" \
