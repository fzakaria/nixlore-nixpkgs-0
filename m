From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ob-xf: set strictDeps and __structuredAttrs
Date: Wed, 13 May 2026 21:55:31 +0000
Message-ID: <519933.patch.0102d452a361@nixpkgs.nixlore.dev>
In-Reply-To: <519933@nixpkgs.nixlore.dev>
References: <519933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519933/commits/0102d452a3615f9de6753a7e9350da534870837f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/actions/runs/25826931072/job/75882374953
---
 pkgs/by-name/ob/ob-xf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
index 903840edf8f7..c0112305c657 100644
--- a/pkgs/by-name/ob/ob-xf/package.nix
+++ b/pkgs/by-name/ob/ob-xf/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
