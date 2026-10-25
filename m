From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-excalidraw: 2026.3.0 -> 2026.10.0
Date: Sun, 25 Oct 2026 13:49:25 +0000
Message-ID: <578806.patch.ddbbca084934@nixpkgs.nixlore.dev>
In-Reply-To: <578806@nixpkgs.nixlore.dev>
References: <578806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578806/commits/ddbbca084934ba38198c2e913c2be326c5861493
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-excalidraw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-excalidraw/package.nix b/pkgs/by-name/ji/jitsi-excalidraw/package.nix
index cc9db60dce8f..90a79a4bd008 100644
--- a/pkgs/by-name/ji/jitsi-excalidraw/package.nix
+++ b/pkgs/by-name/ji/jitsi-excalidraw/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "jitsi-excalidraw-backend";
-  version = "2026.3.0";
+  version = "2026.10.0";
 
   src = fetchFromGitHub {
     owner = "jitsi";
     repo = "excalidraw-backend";
     rev = version;
-    hash = "sha256-ji5qSnT/FNHEDm6v8Fw9SW3N9RzEr2AbeQq+PNehZGo=";
+    hash = "sha256-fmrhYaagPhJ3bSyH02en+v1yh6KbvjpNLdS1VRs0MXc=";
   };
 
-  npmDepsHash = "sha256-lOytyKRu7kh3UcUkbEEErntqb7aUzULK1SfQrCvvIBw=";
+  npmDepsHash = "sha256-cT8TKqmiWvcf+FPtDyAvJw+89xxyGJgBHE+XnyA+SfE=";
 
   nativeBuildInputs = [ python3 ];
 
