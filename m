From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma: 3.19.0 -> 3.20.1
Date: Tue, 11 Aug 2026 02:47:38 +0000
Message-ID: <551332.patch.79d70dd60990@nixpkgs.nixlore.dev>
In-Reply-To: <551332@nixpkgs.nixlore.dev>
References: <551332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551332/commits/79d70dd609909757d1330bef1d00820ef7e1be99
X-GitHub-Login: r-ryantm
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
