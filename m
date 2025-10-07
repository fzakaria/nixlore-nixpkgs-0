From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tts: 0.26.2 -> 0.27.2
Date: Tue, 07 Oct 2025 12:06:14 +0000
Message-ID: <449483.patch.5dc7c1af0e0a@nixpkgs.nixlore.dev>
In-Reply-To: <449483@nixpkgs.nixlore.dev>
References: <449483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449483/commits/5dc7c1af0e0a7de773b2b9cdf759953dea4fca68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tts/package.nix b/pkgs/by-name/tt/tts/package.nix
index e803495f3e37..d6e9d332fba9 100644
--- a/pkgs/by-name/tt/tts/package.nix
+++ b/pkgs/by-name/tt/tts/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "coqui-tts";
-  version = "0.26.2";
+  version = "0.27.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "idiap";
     repo = "coqui-ai-TTS";
     tag = "v${version}";
-    hash = "sha256-U/U3aXFvqnaV/Msy5wyzAKCUw9XUNplugig6nv5nfZY=";
+    hash = "sha256-CPge6RJOM1CyW4bjjmNiCjOmxktcvcBgM9EDdjQTk7A=";
   };
 
   postPatch =
