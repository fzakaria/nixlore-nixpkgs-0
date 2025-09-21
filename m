From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] rocmPackages.rocr-debug-agent: remove unneeded git dependency
Date: Sun, 21 Sep 2025 05:21:46 +0000
Message-ID: <444860.patch.e5514682abe7@nixpkgs.nixlore.dev>
In-Reply-To: <444860@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860/commits/e5514682abe715fc14daacea9494b2904c9a8930
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
index 2b1501dca51a..54af3dd967e4 100644
--- a/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
@@ -5,7 +5,6 @@
   rocmUpdateScript,
   cmake,
   clr,
-  git,
   rocdbgapi,
   elfutils,
 }:
@@ -24,7 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     clr
-    git
   ];
 
   buildInputs = [
