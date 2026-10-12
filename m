From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrtf: 0.21.10 -> 0.21.14
Date: Mon, 12 Oct 2026 08:14:34 +0000
Message-ID: <573100.patch.4bf422249acc@nixpkgs.nixlore.dev>
In-Reply-To: <573100@nixpkgs.nixlore.dev>
References: <573100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573100/commits/4bf422249accd74c5819aa2a7f6a1999f47df033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrtf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unrtf/package.nix b/pkgs/by-name/un/unrtf/package.nix
index ba156db81b7f..02f46cd457a8 100644
--- a/pkgs/by-name/un/unrtf/package.nix
+++ b/pkgs/by-name/un/unrtf/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unrtf";
-  version = "0.21.10";
+  version = "0.21.14";
 
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
   src = fetchurl {
     url = "https://ftp.gnu.org/gnu/unrtf/unrtf-${finalAttrs.version}.tar.gz";
-    sha256 = "1bil6z4niydz9gqm2j861dkxmqnpc8m7hvidsjbzz7x63whj17xl";
+    sha256 = "sha256-sfcuh/GVvVDbyXS4AJGN9hyIFwbBFxa3vQoZgegblYc=";
   };
 
   nativeBuildInputs = [
