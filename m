From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: set pname and version
Date: Tue, 14 Jul 2026 20:28:35 +0000
Message-ID: <541933.patch.1c34bdfe4cc2@nixpkgs.nixlore.dev>
In-Reply-To: <541933@nixpkgs.nixlore.dev>
References: <541933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541933/commits/1c34bdfe4cc2374dafefd2454eb39f8e798f2d6c
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-install/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-install/package.nix b/pkgs/by-name/ni/nixos-install/package.nix
index babc3b14ad65..ae72a5ad270e 100644
--- a/pkgs/by-name/ni/nixos-install/package.nix
+++ b/pkgs/by-name/ni/nixos-install/package.nix
@@ -9,7 +9,9 @@
   nixosTests,
 }:
 replaceVarsWith {
-  name = "nixos-install";
+  pname = "nixos-install";
+  version = lib.trivial.release;
+
   src = ./nixos-install.sh;
 
   replacements = {
