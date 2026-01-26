From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] livekit-cli: add faukah to maintainers
Date: Mon, 26 Jan 2026 12:03:32 +0000
Message-ID: <483965.patch.cf3f33d24270@nixpkgs.nixlore.dev>
In-Reply-To: <483965@nixpkgs.nixlore.dev>
References: <483965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483965/commits/cf3f33d242701c981e8761b0d117c09cdf3eb641
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index ae440132a8b2..3c648be29133 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -28,7 +28,10 @@ buildGoModule (finalAttrs: {
     description = "Command line interface to LiveKit";
     homepage = "https://livekit.io/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mgdelacroix ];
+    maintainers = with lib.maintainers; [
+      mgdelacroix
+      faukah
+    ];
     mainProgram = "lk";
   };
 })
