From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline-turbo: 1.4.0 -> 1.5.0
Date: Thu, 20 Aug 2026 17:37:31 +0000
Message-ID: <554758.patch.c29b00c2b6ab@nixpkgs.nixlore.dev>
In-Reply-To: <554758@nixpkgs.nixlore.dev>
References: <554758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554758/commits/c29b00c2b6abd531c31df435d8be3b27a38a27d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline-turbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline-turbo/package.nix b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
index b4a6e79cc98d..aabfc86f6f50 100644
--- a/pkgs/by-name/pa/par2cmdline-turbo/package.nix
+++ b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "par2cmdline-turbo";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "animetosho";
     repo = "par2cmdline-turbo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7fE5BOyuAakQD/u7YTgKNKYkPhn2OHwEwQAkegc7QTQ=";
+    hash = "sha256-Cz1VXWEVU93Qt2bNscWWX+71aWb6F7997rBYtjlip1A=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
