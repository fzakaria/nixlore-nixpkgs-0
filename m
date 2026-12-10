From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.30.0 -> 4.32.0
Date: Thu, 10 Dec 2026 04:41:13 +0000
Message-ID: <600158.patch.8faca0c8f332@nixpkgs.nixlore.dev>
In-Reply-To: <600158@nixpkgs.nixlore.dev>
References: <600158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600158/commits/8faca0c8f332af15fd5bab77c4e9b81b39d0ae48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210044113.Yp3JaVLzGdoWtqlfDXm8s84bkjC6fQACo-IXsySx4xw@z>

---
 pkgs/by-name/le/ledger-live-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index 87b0a9fa8568..a84a4506fad1 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ledger-live-desktop";
-  version = "4.30.0";
+  version = "4.32.0";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/ledger-live-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-ca8hz4LmMzxbwtE7cD2M8gUMad0E21J2r6ElyEb8yyk=";
+    hash = "sha256-XLbE9eJUbFy8gaC2anmbjXqs3adsg8b274L4fo0gO/w=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
