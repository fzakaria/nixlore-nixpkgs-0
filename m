From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocmd: use pname
Date: Sun, 01 Feb 2026 22:28:10 +0000
Message-ID: <486065.patch.bc41977b0f03@nixpkgs.nixlore.dev>
In-Reply-To: <486065@nixpkgs.nixlore.dev>
References: <486065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486065/commits/bc41977b0f032e74eab0597de6eda53257523660
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiocmd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiocmd/default.nix b/pkgs/development/python-modules/aiocmd/default.nix
index a35a63f5f002..8bde646b16d6 100644
--- a/pkgs/development/python-modules/aiocmd/default.nix
+++ b/pkgs/development/python-modules/aiocmd/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 buildPythonPackage rec {
-  name = "aiocmd";
+  pname = "aiocmd";
   version = "0.1.5";
   src = fetchFromGitHub {
     owner = "KimiNewt";
