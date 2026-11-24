From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onetbb: enable strictDeps
Date: Tue, 24 Nov 2026 12:43:27 +0000
Message-ID: <592553.patch.fcd6e9f3b755@nixpkgs.nixlore.dev>
In-Reply-To: <592553@nixpkgs.nixlore.dev>
References: <592553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592553/commits/fcd6e9f3b7557be67f5b336b121339adf124c290
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onetbb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index 6f688a807f97..d1750c513648 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     hwloc
   ];
 
+  strictDeps = true;
+
   doCheck = !stdenv.hostPlatform.isStatic;
 
   dontUseNinjaCheck = true;
