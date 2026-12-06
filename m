From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-ttf: 0.9.1 -> 0.9.2
Date: Sun, 06 Dec 2026 13:19:20 +0000
Message-ID: <598307.patch.dea0694e7cda@nixpkgs.nixlore.dev>
In-Reply-To: <598307@nixpkgs.nixlore.dev>
References: <598307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598307/commits/dea0694e7cda103b6ab73140b647719ac1ad4984
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenTTD/OpenTTD-TTF/releases/tag/0.9.2
---
 pkgs/by-name/op/openttd-ttf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openttd-ttf/package.nix b/pkgs/by-name/op/openttd-ttf/package.nix
index df9529f42963..46e465ca0ca5 100644
--- a/pkgs/by-name/op/openttd-ttf/package.nix
+++ b/pkgs/by-name/op/openttd-ttf/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openttd-ttf";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "OpenTTD";
     repo = "openttd-ttf";
     tag = finalAttrs.version;
-    hash = "sha256-B3tQkZeG7rQelr0xGTw/BoTSTzdvBG0SLlOB+9mzEFo=";
+    hash = "sha256-AKDHwn6vYZLzK38oPwZI9N3E5bJOud1CsHHgXS9RMHY=";
   };
 
   nativeBuildInputs = [
