From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serie: 0.10.2 -> 0.11.0
Date: Sun, 22 Nov 2026 15:43:24 +0000
Message-ID: <591768.patch.4dc888f855fe@nixpkgs.nixlore.dev>
In-Reply-To: <591768@nixpkgs.nixlore.dev>
References: <591768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591768/commits/4dc888f855fe8e704be93ab0f1283c0f7643fd35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
index d4ddb03266fe..3f30ca3bc18b 100644
--- a/pkgs/by-name/se/serie/package.nix
+++ b/pkgs/by-name/se/serie/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "serie";
-  version = "0.10.2";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "serie";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0uw2vR8eXdkNXpBUzutfCz3yaNF+2VcCEXDshg6Xoy4=";
+    hash = "sha256-LrdpRPpl9vcIKbNsw8mvj/fD7lKAJxnh947wMVQZ7IQ=";
   };
 
-  cargoHash = "sha256-H3wSUDbXHIEVxdIO9sWPAPM/1R3GsGOebFASCrW1fSw=";
+  cargoHash = "sha256-Ye9JXMAc0zBDChCsvkXCC5bVAHq+zxKLzkB198ui0nA=";
 
   nativeCheckInputs = [ gitMinimal ];
 
