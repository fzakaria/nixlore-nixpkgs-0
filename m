From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vllm: add @LunNova as maintainer
Date: Mon, 02 Mar 2026 01:50:07 +0000
Message-ID: <495680.patch.a911854ed6de@nixpkgs.nixlore.dev>
In-Reply-To: <495680@nixpkgs.nixlore.dev>
References: <495680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495680/commits/a911854ed6de8f6b940e9e6279dfa06717dad3f3
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Primarily to ensure this package continues to work on ROCm
---
 pkgs/development/python-modules/vllm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 87ee948a0d8b..4797383a3c17 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -590,6 +590,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       happysalada
       lach
       daniel-fahey
+      LunNova # esp. for ROCm
     ];
     badPlatforms = [
       # CMake Error at cmake/cpu_extension.cmake:188 (message):
