From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ghostel: 0.18.1-unstable-2026-04-24 -> 0.18.1-unstable-2026-04-28
Date: Tue, 28 Apr 2026 21:20:06 +0000
Message-ID: <514557.patch.4b65c852e022@nixpkgs.nixlore.dev>
In-Reply-To: <514557@nixpkgs.nixlore.dev>
References: <514557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514557/commits/4b65c852e02280f51858b3512934508d5c019489
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/ghostel/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index 7d93f45ed037..772a1c5f84fe 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -13,13 +13,13 @@ let
 
   pname = "ghostel";
 
-  version = "0.18.1-unstable-2026-04-24";
+  version = "0.18.1-unstable-2026-04-28";
 
   src = fetchFromGitHub {
     owner = "dakra";
     repo = "ghostel";
-    rev = "fdfb68f70ca6f43277ef8a0ba4103631857e4ad4";
-    hash = "sha256-u3zUj5uUHqFEP7mjmADNB6n6n/LmGR6ne0ylalop8WI=";
+    rev = "90f1f71d022910a5f86da1d413ea155422eac5dc";
+    hash = "sha256-653lCO6RQW1wgFJE6/J0f2I4xTBZ7QnqwEmB02REJdY=";
   };
 
   module = stdenv.mkDerivation (finalAttrs: {
