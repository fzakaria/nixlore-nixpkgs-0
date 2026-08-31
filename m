From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simdutf: enable strictDeps
Date: Mon, 31 Aug 2026 09:43:01 +0000
Message-ID: <558319.patch.5917192c029f@nixpkgs.nixlore.dev>
In-Reply-To: <558319@nixpkgs.nixlore.dev>
References: <558319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558319/commits/5917192c029ffc1a28f47f0553d73773400019dc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simdutf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index 236cbebfcd21..57114e81a3a2 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   passthru = {
