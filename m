From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: 0.26.1 -> 0.26.2
Date: Sun, 06 Sep 2026 15:57:25 +0000
Message-ID: <560587.patch.395048de4653@nixpkgs.nixlore.dev>
In-Reply-To: <560587@nixpkgs.nixlore.dev>
References: <560587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560587/commits/395048de4653935478d2a1de23923b6bb48cff83
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a number of security issues. See the upstream release notes for
more information:
  https://github.com/hickory-dns/hickory-dns/releases/tag/v0.26.2

(cherry picked from commit 36b8fda00b618569a50f2239c8ef8a8a7b422d70)
---
 pkgs/by-name/hi/hickory-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 48c1d31fc580..793837cb7a53 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hickory-dns";
-  version = "0.26.1";
+  version = "0.26.2";
 
   src = fetchFromGitHub {
     owner = "hickory-dns";
     repo = "hickory-dns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jRcq9b409O5bjta8hFLFBFC6ILf8QA2EZ8tQqk2m1Rk=";
+    hash = "sha256-qwyMfjo3LTyvxwRlQ/4Odc3yZsSuA4cn7zj/KLCfRSs=";
   };
 
-  cargoHash = "sha256-zszSkclNCLGVchWiNdtNLJeY2j5CmubjMjhwVwsvRP8=";
+  cargoHash = "sha256-TsawTK+MaQ8isxa+/lROTgnA2u26XKjZCtRFUKLRbrw=";
 
   buildFeatures = [
     "blocklist"
