From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tsgolint: fix version starting with v
Date: Tue, 13 Jan 2026 16:41:47 +0000
Message-ID: <479740.patch.369f2b916025@nixpkgs.nixlore.dev>
In-Reply-To: <479740@nixpkgs.nixlore.dev>
References: <479740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479740/commits/369f2b916025d8bdf159350aecadb55368102479
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsgolint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsgolint/package.nix b/pkgs/by-name/ts/tsgolint/package.nix
index c2e683725582..cc8952259a4a 100644
--- a/pkgs/by-name/ts/tsgolint/package.nix
+++ b/pkgs/by-name/ts/tsgolint/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tsgolint";
-  version = "v0.10.1";
+  version = "0.10.1";
 
   src = applyPatches rec {
     src = fetchFromGitHub {
       owner = "oxc-project";
       repo = "tsgolint";
-      tag = finalAttrs.version;
+      tag = "v${finalAttrs.version}";
       hash = "sha256-6cDQjYVNfujIh3s+9pNCfqUEtfdvgx66oZoENqpJ7jE=";
       fetchSubmodules = true;
     };
