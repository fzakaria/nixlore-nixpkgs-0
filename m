From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chocolatey: enable structured attrs
Date: Thu, 21 May 2026 19:39:01 +0000
Message-ID: <522770.patch.0f93bf2af736@nixpkgs.nixlore.dev>
In-Reply-To: <522770@nixpkgs.nixlore.dev>
References: <522770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522770/commits/0f93bf2af736a334bdeed5c0d40076f218a2bbd4
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chocolatey/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ch/chocolatey/package.nix b/pkgs/by-name/ch/chocolatey/package.nix
index 2ed71059a89c..95b3f2b9f9d0 100644
--- a/pkgs/by-name/ch/chocolatey/package.nix
+++ b/pkgs/by-name/ch/chocolatey/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   dontStrip = true;
