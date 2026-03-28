From: "thelissimus" <thelissimus@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] saw-tools: add thelissimus to maintainers
Date: Sat, 28 Mar 2026 08:07:16 +0000
Message-ID: <504316.patch.fd42e736f990@nixpkgs.nixlore.dev>
In-Reply-To: <504316@nixpkgs.nixlore.dev>
References: <504316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504316/commits/fd42e736f9909fc4b86237f6d1a8ccf99f9ac837
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saw-tools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/saw-tools/package.nix b/pkgs/by-name/sa/saw-tools/package.nix
index 888a92510f4b..c08c9abc222c 100644
--- a/pkgs/by-name/sa/saw-tools/package.nix
+++ b/pkgs/by-name/sa/saw-tools/package.nix
@@ -57,7 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
     platforms = lib.attrNames sources;
-    maintainers = [ lib.maintainers.thoughtpolice ];
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      thelissimus
+    ];
     mainProgram = "saw";
   };
 })
