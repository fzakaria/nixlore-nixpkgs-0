From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgeddon: 11.52 -> 12.10
Date: Tue, 04 Nov 2025 22:29:10 +0000
Message-ID: <458631.patch.db8c97b9d009@nixpkgs.nixlore.dev>
In-Reply-To: <458631@nixpkgs.nixlore.dev>
References: <458631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458631/commits/db8c97b9d0090e1dadddb595a1ed1769d973265d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airgeddon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airgeddon/package.nix b/pkgs/by-name/ai/airgeddon/package.nix
index df0c0dc61510..22c64f930159 100644
--- a/pkgs/by-name/ai/airgeddon/package.nix
+++ b/pkgs/by-name/ai/airgeddon/package.nix
@@ -115,13 +115,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "airgeddon";
-  version = "11.52";
+  version = "12.10";
 
   src = fetchFromGitHub {
     owner = "v1s1t0r1sh3r3";
     repo = "airgeddon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FQB348wOXi89CnjS32cwZwTewjkguTbhK5Izvh/74Q0=";
+    hash = "sha256-4RxWFNNUBa8P7Oc4e/ToI4ruJnNT20OdWzbMpGldJGY=";
   };
 
   strictDeps = true;
