From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/52] upscaler: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:54 +0000
Message-ID: <564645.patch.8146701d75d9@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/8146701d75d904aef76d2627cb65d58d53e5ffb9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upscaler/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/up/upscaler/package.nix b/pkgs/by-name/up/upscaler/package.nix
index 24bebae431f5..246e2369459e 100644
--- a/pkgs/by-name/up/upscaler/package.nix
+++ b/pkgs/by-name/up/upscaler/package.nix
@@ -37,8 +37,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail '"upscayl-bin",' '"${lib.getExe upscayl-ncnn}",'
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     wrapGAppsHook4
     meson
