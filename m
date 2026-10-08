From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] containerd: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:07 +0000
Message-ID: <571819.patch.67b167d1d477@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/67b167d1d4774cdd86d7305b4df6d9f0d766038b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 6ad0e422168d..037faec43df4 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -43,8 +43,6 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     util-linux
   ]
