From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] collapseos-cvm: use https for sources
Date: Wed, 04 Mar 2026 13:14:29 +0000
Message-ID: <496560.patch.9543cebf01ac@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/9543cebf01ac5c86d14013b8c98add5664ddab74
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/co/collapseos-cvm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/collapseos-cvm/package.nix b/pkgs/by-name/co/collapseos-cvm/package.nix
index 48b519ff1e15..38b3d03a6b00 100644
--- a/pkgs/by-name/co/collapseos-cvm/package.nix
+++ b/pkgs/by-name/co/collapseos-cvm/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "collapseos-cvm";
   version = "20220316";
   src = fetchurl {
-    url = "http://collapseos.org/files/collapseos-${finalAttrs.version}.tar.gz";
+    url = "https://collapseos.org/files/collapseos-${finalAttrs.version}.tar.gz";
     hash = "sha256-8bt6wj93T82K9fqtuC/mctkMCzfvW0taxv6QAKeJb5g=";
   };
   buildInputs = [ ncurses ];
