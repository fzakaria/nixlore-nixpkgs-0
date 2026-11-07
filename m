From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensp: enable structuredAttrs
Date: Sat, 07 Nov 2026 23:55:17 +0000
Message-ID: <584750.patch.2a16ddeb1478@nixpkgs.nixlore.dev>
In-Reply-To: <584750@nixpkgs.nixlore.dev>
References: <584750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584750/commits/2a16ddeb1478e6fdbeaa9cd4724217ab16529914
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/opensp/package.nix b/pkgs/by-name/op/opensp/package.nix
index 4fba52c803f1..ee7566c553f0 100644
--- a/pkgs/by-name/op/opensp/package.nix
+++ b/pkgs/by-name/op/opensp/package.nix
@@ -79,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # fails
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Suite of SGML/XML processing tools";
     license = lib.licenses.mit;
