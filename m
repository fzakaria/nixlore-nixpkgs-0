From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: 0.26.0 -> 0.28.0
Date: Sat, 20 Sep 2025 14:39:01 +0000
Message-ID: <444656.patch.768ac0b0ed41@nixpkgs.nixlore.dev>
In-Reply-To: <444656@nixpkgs.nixlore.dev>
References: <444656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444656/commits/768ac0b0ed41e4d935c94149502f9411eff35179
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: [v0.27.0](https://github.com/loft-sh/vcluster/releases/tag/v0.27.0)
and [v0.28.0](https://github.com/loft-sh/vcluster/releases/tag/v0.28.0)

Diff: https://github.com/loft-sh/vcluster/compare/v0.26.0...v0.28.0
---
 pkgs/by-name/vc/vcluster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index c2308ccfe660..510f51d0d618 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "vcluster";
-  version = "0.26.0";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
     tag = "v${version}";
-    hash = "sha256-NLZmtiQ4fM5iKjdvV4TsTed9sOSpQH6KYctsSJJ8Mdk=";
+    hash = "sha256-ddt9UDLKlC16ki+D35Ct1uvygeFb++fNeHVps0vCsPA=";
   };
 
   vendorHash = null;
