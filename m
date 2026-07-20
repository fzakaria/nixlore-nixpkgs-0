From: "permahorse" <13556996+permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: 21.0.559 -> 22.0.368
Date: Mon, 20 Jul 2026 08:08:42 +0000
Message-ID: <543756.patch.c12a02d1036c@nixpkgs.nixlore.dev>
In-Reply-To: <543756@nixpkgs.nixlore.dev>
References: <543756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543756/commits/c12a02d1036cb23375f717c3bbc8abf718f6a93b
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/houdini/runtime.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/houdini/runtime.nix b/pkgs/by-name/ho/houdini/runtime.nix
index 21925c008649..32cc25918334 100644
--- a/pkgs/by-name/ho/houdini/runtime.nix
+++ b/pkgs/by-name/ho/houdini/runtime.nix
@@ -1,12 +1,12 @@
 { requireFile, callPackage }:
 
 callPackage ./runtime-build.nix rec {
-  version = "21.0.559";
+  version = "22.0.368";
   eulaDate = "2021-10-13";
   src = requireFile {
-    name = "houdini-${version}-linux_x86_64_gcc11.2.tar.gz";
-    hash = "sha256-bZmoH1NKQhhMAhIl3pTL7irUZ7HrOhS8R7GApLD5514=";
+    name = "houdini-${version}-linux_x86_64_gcc14.2.tar.gz";
+    hash = "sha256-h2UzXwkKgyl2i0FbZLyfuAoNmWOxP2NFWtBC4y01NhY=";
     url = "https://www.sidefx.com/download/daily-builds/?show_launcher=false&production=true&linux=true";
   };
-  outputHash = "sha256-/7ctlMUoyJdPdBQV7rRO9pWcg9bXcnMJsB9TN/Jo8QQ=";
+  outputHash = "sha256-sJwKbkmHykgyP6yio5W8FVxLWm2S0PEQz5RVRF3cbfI=";
 }
