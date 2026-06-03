From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] supercollider: remove spurious comments
Date: Wed, 03 Jun 2026 18:30:22 +0000
Message-ID: <527684.patch.3652bf618273@nixpkgs.nixlore.dev>
In-Reply-To: <527684@nixpkgs.nixlore.dev>
References: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684/commits/3652bf618273cb823ef595aa9a0de2952c26af41
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../supercollider/plugins/sc3-plugins.nix           | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index 5dd3e9695392..a3203e87bc06 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -18,19 +18,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-CW9JVVdgeITg2/0TLprw1V8WW4VhBmCN2Ns8XmiZKh0=";
   };
 
-  patches = [
-    # (fetchpatch2 {
-    #   url = "https://github.com/supercollider/sc3-plugins/commit/3dc56bf7fcc1f2261afc13f96da762b78bcbfa51.patch";
-    #   hash = "sha256-lvXvGunfmjt6i+XPog14IKdnH1Qk8vefxplSDkXXXHU=";
-    # })
-
-    # Fix build with GCC 15
-    # (fetchpatch2 {
-    #   url = "https://github.com/supercollider/sc3-plugins/commit/deaa55a7204bedf65a2000a463ae87a481bf3eb8.patch";
-    #   hash = "sha256-d8+4ZmedAwVt/AlU/YKqQF+80shEa8DiPnvMwJtW/RM=";
-    # })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [ cmake ];
