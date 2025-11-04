From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isle-portable: 0-unstable-2025-10-18 -> 0-unstable-2025-11-03
Date: Tue, 04 Nov 2025 17:35:47 +0000
Message-ID: <458534.patch.5664a353a596@nixpkgs.nixlore.dev>
In-Reply-To: <458534@nixpkgs.nixlore.dev>
References: <458534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458534/commits/5664a353a596bf8fab1064918a2b527b40ebd73f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 82349c4ab717..390eb09089a1 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -29,13 +29,13 @@
 stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   name = "isle-portable";
-  version = "0-unstable-2025-10-18";
+  version = "0-unstable-2025-11-03";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "isle-portable";
-    rev = "b06f05ccf908e208bf8d139ac8adee0e6905803d";
-    hash = "sha256-VOfUK2kiTEQdkhO2cVyec3nJ5V3dbqFG0HPr6dOTVMs=";
+    rev = "d6aaa6b9daf3dd2a858ec127bbb14099bb3886b4";
+    hash = "sha256-azNB3oVQl4yxr4LG0NUY8XomWphlizpf6bqmfcrMqsw=";
     fetchSubmodules = true;
   };
 
