From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmserve: 0.0.8 -> 0.0.10
Date: Sat, 11 Jul 2026 09:40:38 +0000
Message-ID: <540692.patch.a7c0903d4b01@nixpkgs.nixlore.dev>
In-Reply-To: <540692@nixpkgs.nixlore.dev>
References: <540692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540692/commits/a7c0903d4b01f0a760a71824d322ce410a272872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmserve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmserve/package.nix b/pkgs/by-name/ll/llmserve/package.nix
index e9f04e89a190..e50adcffb25b 100644
--- a/pkgs/by-name/ll/llmserve/package.nix
+++ b/pkgs/by-name/ll/llmserve/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmserve";
-  version = "0.0.8";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
     owner = "AlexsJones";
     repo = "llmserve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j4ko8AkrIOWlM1Tkl/pGMI1PzQc6yImCAZXEmO/NBko=";
+    hash = "sha256-V0DtCjTQhgfO/WQy/OZc2ayDY9nl2YzstCnsoRAJDFo=";
   };
 
-  cargoHash = "sha256-jwCQSm4k1YofCn2r5IX+knXbTo70bsAVHIxojeLpkqI=";
+  cargoHash = "sha256-5svPhLTpWfJgDVNyoytF42efiXzSZ2vbbrglSuNl3Ck=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
