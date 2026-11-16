From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] catch2_3: enable structuredAttrs
Date: Mon, 16 Nov 2026 17:57:42 +0000
Message-ID: <589110.patch.01cb8047816f@nixpkgs.nixlore.dev>
In-Reply-To: <589110@nixpkgs.nixlore.dev>
References: <589110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589110/commits/01cb8047816f9b986c874a45704b1c63c8c827d1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catch2_3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index 9310756ed5ab..22259adf7459 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit spdlog;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Modern, C++-native, test framework for unit-tests";
     homepage = "https://github.com/catchorg/Catch2";
