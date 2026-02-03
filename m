From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vc4-newlib: set pname and version
Date: Tue, 03 Feb 2026 22:56:28 +0000
Message-ID: <486734.patch.083b7a19aac0@nixpkgs.nixlore.dev>
In-Reply-To: <486734@nixpkgs.nixlore.dev>
References: <486734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486734/commits/083b7a19aac0fc2967a8c571d0bf96da5db3d2b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/vc4/newlib.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/misc/vc4/newlib.nix b/pkgs/development/misc/vc4/newlib.nix
index f1012186b1c3..4575a4149f31 100644
--- a/pkgs/development/misc/vc4/newlib.nix
+++ b/pkgs/development/misc/vc4/newlib.nix
@@ -9,7 +9,9 @@
 }:
 
 stdenvNoLibc.mkDerivation {
-  name = "newlib";
+  pname = "vc4-newlib";
+  version = "0-unstable-2017-01-08";
+
   src = fetchFromGitHub {
     owner = "itszor";
     repo = "newlib-vc4";
