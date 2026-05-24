From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] jank: update jank package revision and add documentation
Date: Sun, 24 May 2026 19:55:35 +0000
Message-ID: <523741.patch.f2b99e2e4c8a@nixpkgs.nixlore.dev>
In-Reply-To: <523741@nixpkgs.nixlore.dev>
References: <523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523741/commits/f2b99e2e4c8a0e156d000636d93743f867e39675
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the revision for the jank package and added note about structured attributes to satisfy nix tests.
---
 pkgs/by-name/ja/jank/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 3235d544bd65..da05a41e62fa 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -36,15 +36,16 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "jank";
   version = "unstable-0.1-alpha-2026-05-22";
 
+  # add these two lines to satisfy nix tests
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "jank-lang";
     repo = "jank";
-    #rev = "86cd33b8edb7504209719f43391a185b84211a0c";
+    # rev = "86cd33b8edb7504209719f43391a185b84211a0c";
     rev = "7d185b25dacce7950bf7194830aad90c5b1bb6aa";
-    #hash = lib.fakeHash;
+    # hash = lib.fakeHash;
     hash = "sha256-og8BVjFAQwlS2M9js6+5lk6VMZXLuySH+eC5pLvmA8I=";
     fetchSubmodules = true;
 
