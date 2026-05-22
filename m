From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scoop-installer: enable structured attrs
Date: Fri, 22 May 2026 07:12:56 +0000
Message-ID: <522935.patch.d933e3b802f8@nixpkgs.nixlore.dev>
In-Reply-To: <522935@nixpkgs.nixlore.dev>
References: <522935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522935/commits/d933e3b802f8260dd92c987e599af6b36f3372bc
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scoop-installer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/scoop-installer/package.nix b/pkgs/by-name/sc/scoop-installer/package.nix
index 232289e40d1f..604a44e855f6 100644
--- a/pkgs/by-name/sc/scoop-installer/package.nix
+++ b/pkgs/by-name/sc/scoop-installer/package.nix
@@ -20,6 +20,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-3/fU4UGou2n4wBhj9gqRDrmdbzMd9pWuNn2gZbeCF/0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
