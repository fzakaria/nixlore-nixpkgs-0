From: "iivusly" <52052910+iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisky: 2.3.2 -> 2.3.5
Date: Wed, 16 Jul 2025 21:02:12 +0000
Message-ID: <425916.patch.d28e064e5d44@nixpkgs.nixlore.dev>
In-Reply-To: <425916@nixpkgs.nixlore.dev>
References: <425916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425916/commits/d28e064e5d4478cf77f5124b8a344eccb85d423b
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisky/package.nix b/pkgs/by-name/wh/whisky/package.nix
index 5737c2c81e91..e25fab3b1f78 100644
--- a/pkgs/by-name/wh/whisky/package.nix
+++ b/pkgs/by-name/wh/whisky/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whisky";
-  version = "2.3.2";
+  version = "2.3.5";
 
   src = fetchzip {
     extension = "zip";
     name = "Whisky.app";
     url = "https://github.com/IsaacMarovitz/Whisky/releases/download/v${finalAttrs.version}/Whisky.zip";
-    hash = "sha256-rA2z3/So54KkXGc3CpF4m46ImL/SokSPxHmmXP0bfcY=";
+    hash = "sha256-tETDj83dCZJdJCGpXyK6pdhwr70sYWCknBHybMAWHzU=";
   };
 
   sourceRoot = ".";
