From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nqp: 2025.06.1 -> 2025.08
Date: Fri, 29 Aug 2025 04:28:04 +0000
Message-ID: <438120.patch.d590552559d7@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120/commits/d590552559d71dbcc3e547ac2d06de4319230643
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index ef145c37003c..2fee5ea32d49 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nqp";
-  version = "2025.06.1";
+  version = "2025.08";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "Raku";
     repo = "nqp";
     tag = finalAttrs.version;
-    hash = "sha256-zM3JilRBbx2r8s+dj9Yn8m2SQfQFnn1bxOUiz3Q7FT8=";
+    hash = "sha256-iezz43TZdwbdXOWuffTBFImPh2EdaEpQNTr6BsYfDaA=";
     fetchSubmodules = true;
   };
 
