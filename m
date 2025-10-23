From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vital: add maintainer l1npengtul
Date: Thu, 23 Oct 2025 12:31:01 +0000
Message-ID: <454877.patch.46b2761c272f@nixpkgs.nixlore.dev>
In-Reply-To: <454877@nixpkgs.nixlore.dev>
References: <454877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454877/commits/46b2761c272fc223cd8ccc1c05a17165fd355240
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vital/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index 1cf7b72c8a62..1b271c81ad39 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -98,7 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.unfree; # https://vital.audio/eula/
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ PowerUser64 ];
+    maintainers = with lib.maintainers; [
+      PowerUser64
+      l1npengtul
+    ];
     mainProgram = "Vital";
   };
 })
