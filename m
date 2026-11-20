From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmi: use compound license metadata
Date: Fri, 20 Nov 2026 16:29:58 +0000
Message-ID: <590904.patch.48166a2846d1@nixpkgs.nixlore.dev>
In-Reply-To: <590904@nixpkgs.nixlore.dev>
References: <590904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590904/commits/48166a2846d10aafaa3006fa1b0645b6f785d78d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT 6.2 Sol)
---
 pkgs/by-name/wa/wasmi/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
index 953ed0e1bfca..aac0d0e390fd 100644
--- a/pkgs/by-name/wa/wasmi/package.nix
+++ b/pkgs/by-name/wa/wasmi/package.nix
@@ -30,10 +30,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Efficient and versatile WebAssembly interpreter for embedded systems";
     homepage = "https://github.com/wasmi-labs/wasmi";
     changelog = "https://github.com/wasmi-labs/wasmi/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "wasmi";
   };
