From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] citrix_workspace: add maintainer khaneliman
Date: Tue, 09 Jun 2026 15:18:04 +0000
Message-ID: <529980.patch.5344cc378928@nixpkgs.nixlore.dev>
In-Reply-To: <529980@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980/commits/5344cc3789285f4f1f326466983cd0ea7b30cb44
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 453ffec1cf82..610c8ed4aea9 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -429,7 +429,10 @@ stdenv.mkDerivation rec {
     description = "Citrix Workspace";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ flacks ];
+    maintainers = with lib.maintainers; [
+      khaneliman
+      flacks
+    ];
     inherit homepage;
   };
 }
