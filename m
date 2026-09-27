From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mro-unicode: fix version; enable strictDeps, structuredAttrs
Date: Sun, 27 Sep 2026 00:14:45 +0000
Message-ID: <567291.patch.27edb5c7fc07@nixpkgs.nixlore.dev>
In-Reply-To: <567291@nixpkgs.nixlore.dev>
References: <567291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567291/commits/27edb5c7fc078806903f19b8aa9b121d04332519
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mro-unicode/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mr/mro-unicode/package.nix b/pkgs/by-name/mr/mro-unicode/package.nix
index 8b87d66f2cb4..45c17cfec91e 100644
--- a/pkgs/by-name/mr/mro-unicode/package.nix
+++ b/pkgs/by-name/mr/mro-unicode/package.nix
@@ -6,7 +6,10 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mro-unicode";
-  version = "unstable-2013-05-25";
+  version = "0-unstable-2013-05-31";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/phjamr/MroUnicode/raw/f297de070f7eba721a47c850e08efc119d3bfbe8/MroUnicode-Regular.ttf";
