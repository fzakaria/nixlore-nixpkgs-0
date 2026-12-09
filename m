From: "Johannes Kleine" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gensio: 3.0.2 -> 3.0.5
Date: Wed, 09 Dec 2026 22:25:03 +0000
Message-ID: <600057.patch.0c5d13787492@nixpkgs.nixlore.dev>
In-Reply-To: <600057@nixpkgs.nixlore.dev>
References: <600057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600057/commits/0c5d137874923fbe7aa6bf1e642889f638ae0f3e
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gensio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gensio/package.nix b/pkgs/by-name/ge/gensio/package.nix
index c48cb63b2411..b279da58d5cd 100644
--- a/pkgs/by-name/ge/gensio/package.nix
+++ b/pkgs/by-name/ge/gensio/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gensio";
-  version = "3.0.2";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "cminyard";
     repo = "gensio";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5gxBz6m0tyVESeYe5L6z6PZFhrzqVmQuUFYxtd8n9Jc=";
+    sha256 = "sha256-UCbdppquGXTpRRlMZ+botSd1OZ+ztqudV8Bd/7Lk51I=";
   };
 
   passthru = {
