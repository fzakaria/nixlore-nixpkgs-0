From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nominal: run nix fmt
Date: Wed, 21 Jan 2026 15:38:31 +0000
Message-ID: <482317.patch.fffc00901c80@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/fffc00901c80cd3f1e78993e0ec27688793e74b4
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal-streaming/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
index 8a4b32a7b8e8..6c746b83dc5b 100644
--- a/pkgs/development/python-modules/nominal-streaming/default.nix
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -47,7 +47,8 @@ buildPythonPackage rec {
   };
   nativeBuildInputs = [
     pkg-config
-  ] ++ (with rustPlatform; [
+  ]
+  ++ (with rustPlatform; [
     bindgenHook
     cargoSetupHook
     maturinBuildHook
