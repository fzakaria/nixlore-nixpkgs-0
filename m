From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] livekit-cli: 1.5.1 -> 2.13.1
Date: Mon, 26 Jan 2026 12:03:30 +0000
Message-ID: <483965.patch.4a35e9842dbd@nixpkgs.nixlore.dev>
In-Reply-To: <483965@nixpkgs.nixlore.dev>
References: <483965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483965/commits/4a35e9842dbd4c819175578e97543eadfcd606f3
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index bb1297cf3cc9..468d85ea5db8 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -6,24 +6,24 @@
 
 buildGoModule rec {
   pname = "livekit-cli";
-  version = "1.5.1";
+  version = "2.13.1";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit-cli";
-    rev = "v${version}";
-    hash = "sha256-J5tg3nm2pEemEZcIpObcxH+G4ByzvUtoSyy92CcWr6M=";
+    tag = "v${version}";
+    hash = "sha256-ZxMqZIkJzI/FeuCbBr9H+2bDNmPKjNEW8LFcuaO3Lfs=";
   };
 
-  vendorHash = "sha256-ywHTIuiZaoY3p7hTsnImcCpuwMXHQZcnRsWerIlOU4o=";
+  vendorHash = "sha256-CejPt5+dJEBEuBbliRkaHEXzZlOsddSXQaJ87CJxGyU=";
 
-  subPackages = [ "cmd/livekit-cli" ];
+  subPackages = [ "cmd/lk" ];
 
   meta = {
     description = "Command line interface to LiveKit";
     homepage = "https://livekit.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mgdelacroix ];
-    mainProgram = "livekit-cli";
+    mainProgram = "lk";
   };
 }
