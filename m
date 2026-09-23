From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lexbor: 3.0.0-unstable-2026-07-15 -> 3.0.1-unstable-2026-09-17
Date: Wed, 23 Sep 2026 22:34:36 +0000
Message-ID: <566342.patch.1368ed4964ae@nixpkgs.nixlore.dev>
In-Reply-To: <566342@nixpkgs.nixlore.dev>
References: <566342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566342/commits/1368ed4964ae0e97685e5af7643a018d40bd3f76
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexbor/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
index ca2e6fb9fdd1..8a0258034365 100644
--- a/pkgs/by-name/le/lexbor/package.nix
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -7,13 +7,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lexbor";
-  version = "3.0.0-unstable-2026-07-15";
+
+  # https://github.com/lexbor/lexbor/blob/${finalAttr.src.rev}/source/lexbor/core/base.h#L29-L31
+  version = "3.1.0-unstable-2026-09-17";
 
   src = fetchFromGitHub {
     owner = "lexbor";
     repo = "lexbor";
-    rev = "de1d07a7765aad37090cc36f7fac3bb59e21467d";
-    hash = "sha256-e8NcTvLCbyCLeGdmmZBM4fmTirWYrQ/46nNqAjAnDzM=";
+    rev = "61ef2bc586e1a8a42d257b5b3e6a83689d4b8bce";
+    hash = "sha256-XwalZYWJ33t92ld7MlhKefm8BK6zdsZzJp/KIpRQG+Y=";
   };
 
   nativeBuildInputs = [
