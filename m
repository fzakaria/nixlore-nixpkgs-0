From: "thelissimus" <thelissimus@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] saw-tools: fix meta homepage and missing mainProgram
Date: Sat, 28 Mar 2026 08:07:15 +0000
Message-ID: <504316.patch.b941fa398098@nixpkgs.nixlore.dev>
In-Reply-To: <504316@nixpkgs.nixlore.dev>
References: <504316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504316/commits/b941fa3980986ced23a24c0b75e854d22a5bb209
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saw-tools/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/saw-tools/package.nix b/pkgs/by-name/sa/saw-tools/package.nix
index fe8b07b33260..888a92510f4b 100644
--- a/pkgs/by-name/sa/saw-tools/package.nix
+++ b/pkgs/by-name/sa/saw-tools/package.nix
@@ -53,10 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Tools for software verification and analysis";
-    homepage = "https://saw.galois.com";
+    homepage = "https://tools.galois.com/saw";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
     platforms = lib.attrNames sources;
     maintainers = [ lib.maintainers.thoughtpolice ];
+    mainProgram = "saw";
   };
 })
