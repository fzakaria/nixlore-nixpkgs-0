From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jrl-cmakemodules: enable __structuredAttrs and strictDeps
Date: Sun, 06 Sep 2026 08:46:14 +0000
Message-ID: <560467.patch.7664fa84e4fc@nixpkgs.nixlore.dev>
In-Reply-To: <560467@nixpkgs.nixlore.dev>
References: <560467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560467/commits/7664fa84e4fcf4d13b742808239bfd69c77c8b15
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index b759131a6b94..9250517624a0 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "jrl-cmakemodules";
   version = "2.3.0";
 
+  __structuredAttrs = true;
+  srictDeps = true;
+
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
