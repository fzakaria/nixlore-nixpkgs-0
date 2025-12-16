From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/50] python3Packages.parallel-ssh: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:04 +0000
Message-ID: <471221.patch.c865c5caf3eb@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/c865c5caf3ebcd6104bb0c9056b18d41fa1e8e58
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parallel-ssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/parallel-ssh/default.nix b/pkgs/development/python-modules/parallel-ssh/default.nix
index a98411d293bd..04b8feebb7e7 100644
--- a/pkgs/development/python-modules/parallel-ssh/default.nix
+++ b/pkgs/development/python-modules/parallel-ssh/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "ParallelSSH";
     repo = "parallel-ssh";
     tag = version;
-    hash = "sha256-TeNQitaNVbK96Aui8OcKin2sHpF8VlMQmb5ODT2lQh4=";
+    hash = "sha256-ak88VRQplFqogKg+hw03axeXmBEnMLSZq/kdZIdUah8=";
   };
 
   build-system = [
