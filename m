From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openttd-ttf: 0.8 -> 0.9.1
Date: Mon, 26 Oct 2026 15:30:20 +0000
Message-ID: <579274.patch.5d6eca884438@nixpkgs.nixlore.dev>
In-Reply-To: <579274@nixpkgs.nixlore.dev>
References: <579274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579274/commits/5d6eca884438922f3077b40b5b515c3e37e21ec4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenTTD/OpenTTD-TTF/releases/tag/0.9.1
---
 pkgs/by-name/op/openttd-ttf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openttd-ttf/package.nix b/pkgs/by-name/op/openttd-ttf/package.nix
index a60c8c13e045..df9529f42963 100644
--- a/pkgs/by-name/op/openttd-ttf/package.nix
+++ b/pkgs/by-name/op/openttd-ttf/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openttd-ttf";
-  version = "0.8";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "OpenTTD";
     repo = "openttd-ttf";
     tag = finalAttrs.version;
-    hash = "sha256-ZV74ZQ4Z4jw2tjG3kXj4Vo1J+W3BF0SJIFIae9DWLAc=";
+    hash = "sha256-B3tQkZeG7rQelr0xGTw/BoTSTzdvBG0SLlOB+9mzEFo=";
   };
 
   nativeBuildInputs = [
