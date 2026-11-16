From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] potrace: enable strictDeps
Date: Mon, 16 Nov 2026 20:08:29 +0000
Message-ID: <589153.patch.a18b662489f8@nixpkgs.nixlore.dev>
In-Reply-To: <589153@nixpkgs.nixlore.dev>
References: <589153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589153/commits/a18b662489f82026c0d765c9ec51f5f5c613515f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/potrace/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/potrace/package.nix b/pkgs/by-name/po/potrace/package.nix
index d6a37d07d058..b16b556ebc0e 100644
--- a/pkgs/by-name/po/potrace/package.nix
+++ b/pkgs/by-name/po/potrace/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ zlib ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
   doCheck = true;
 
