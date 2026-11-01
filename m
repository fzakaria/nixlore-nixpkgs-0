From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chezmoi: 2.73.3 -> 2.74.0
Date: Sun, 01 Nov 2026 20:41:47 +0000
Message-ID: <581926.patch.63697d8c32cc@nixpkgs.nixlore.dev>
In-Reply-To: <581926@nixpkgs.nixlore.dev>
References: <581926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581926/commits/63697d8c32cc44218d32be5a8e5e7ed1d4562427
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/twpayne/chezmoi/releases/tag/v2.74.0

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ch/chezmoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chezmoi/package.nix b/pkgs/by-name/ch/chezmoi/package.nix
index 7dee114b35f0..2c2507667dbe 100644
--- a/pkgs/by-name/ch/chezmoi/package.nix
+++ b/pkgs/by-name/ch/chezmoi/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chezmoi";
-  version = "2.73.3";
+  version = "2.74.0";
 
   src = fetchFromGitHub {
     owner = "twpayne";
     repo = "chezmoi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y6jXngROGFU6cH4V5wmLAHFFNVIf++joHIqsKhXYC0g=";
+    hash = "sha256-eGhM+N0TKb9vg8j39rry+Trbssn4r/BJLipwYoTfzIc=";
   };
 
-  vendorHash = "sha256-ukLTgpSIRZQWZriZFCfqh6Z4+48e710BpJvgXfS3dOM=";
+  vendorHash = "sha256-ISXhn12APVR54t73ROZzUVoN8JmHJ2cnRJwaHiSdHvg=";
 
   nativeBuildInputs = [
     installShellFiles
