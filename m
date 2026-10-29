From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ntfy-sh: add cacert to nativeBuildInputs
Date: Thu, 29 Oct 2026 23:24:52 +0000
Message-ID: <580722.patch.0eb6db0450ec@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/0eb6db0450ec73e5013e89110cca3127320b0c3b
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 12036c49a5fa..41bd611d1978 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGoModule,
+  cacert,
   fetchFromGitHub,
   buildNpmPackage,
   nixosTests,
@@ -63,6 +64,7 @@ buildGoModule (
     ];
 
     nativeBuildInputs = [
+      cacert
       debianutils
       mkdocs
       python3
