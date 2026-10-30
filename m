From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {luajit_2_1,luajit_2_0}: Mark s390x-linux as unsupported
Date: Fri, 30 Oct 2026 16:17:04 +0000
Message-ID: <581040.patch.e25ae6484aa0@nixpkgs.nixlore.dev>
In-Reply-To: <581040@nixpkgs.nixlore.dev>
References: <581040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581040/commits/e25ae6484aa018d9fd03c96ad6b8d2d4fb041863
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue has been open on GitHub for more than a decade. OpenResty fork seems to have *some* support for it.
---
 pkgs/development/interpreters/luajit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index fede20472a1e..280101b85380 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -172,6 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
       badPlatforms = [
         "loongarch64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/1278
         "riscv64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/628
+        "s390x-linux" # See https://github.com/LuaJIT/LuaJIT/issues/43
         # `#error "No support for PPC64"`
         "powerpc64-linux"
         "powerpc64le-linux"
