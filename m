From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: 10.44 -> 10.46
Date: Fri, 29 Aug 2025 20:25:20 +0000
Message-ID: <438376.patch.6b3c5f79faf6@nixpkgs.nixlore.dev>
In-Reply-To: <438376@nixpkgs.nixlore.dev>
References: <438376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438376/commits/6b3c5f79faf64b36c488320239f3c150c663ce08
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/PCRE2Project/pcre2/blob/pcre2-10.45/NEWS
- https://github.com/PCRE2Project/pcre2/blob/pcre2-10.46/NEWS
---
 pkgs/development/libraries/pcre2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 66d3b5f9ac1b..10b90dd98186 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pcre2";
-  version = "10.44";
+  version = "10.46";
 
   src = fetchurl {
     url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
-    hash = "sha256-008C4RPPcZOh6/J3DTrFJwiNSF1OBH7RDl0hfG713pY=";
+    hash = "sha256-FfvFq6a+7gsXrssEYCrjlDI5OroevY45t8q/fbiDKZ8=";
   };
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
