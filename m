From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aichat: add VZstless as maintainer
Date: Tue, 27 Oct 2026 02:44:59 +0000
Message-ID: <579493.patch.60bcdbcd0848@nixpkgs.nixlore.dev>
In-Reply-To: <579493@nixpkgs.nixlore.dev>
References: <579493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579493/commits/60bcdbcd0848ea5cfbfd4bd8852391d27d36fce1
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aichat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/aichat/package.nix b/pkgs/by-name/ai/aichat/package.nix
index e4ce35f98e60..8e543a0e9c63 100644
--- a/pkgs/by-name/ai/aichat/package.nix
+++ b/pkgs/by-name/ai/aichat/package.nix
@@ -43,7 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Use GPT-4(V), Gemini, LocalAI, Ollama and other LLMs in the terminal";
     homepage = "https://github.com/sigoden/aichat";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mwdomino ];
+    maintainers = with lib.maintainers; [
+      mwdomino
+      VZstless
+    ];
     mainProgram = "aichat";
   };
 })
