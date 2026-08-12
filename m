From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] help2man: enable structuredAttrs
Date: Wed, 12 Aug 2026 18:42:07 +0000
Message-ID: <552006.patch.c330f7459666@nixpkgs.nixlore.dev>
In-Reply-To: <552006@nixpkgs.nixlore.dev>
References: <552006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552006/commits/c330f7459666d77c6d5866a47eec640669397a1c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/help2man/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/help2man/package.nix b/pkgs/by-name/he/help2man/package.nix
index aee62e34cb57..7e19937f788d 100644
--- a/pkgs/by-name/he/help2man/package.nix
+++ b/pkgs/by-name/he/help2man/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/help2man
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Generate man pages from `--help' output";
     mainProgram = "help2man";
