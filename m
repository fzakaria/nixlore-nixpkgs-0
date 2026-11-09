From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcdiag: 0.5.13 -> 0.5.15
Date: Mon, 09 Nov 2026 11:19:09 +0000
Message-ID: <585394.patch.3862d756bc86@nixpkgs.nixlore.dev>
In-Reply-To: <585394@nixpkgs.nixlore.dev>
References: <585394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585394/commits/3862d756bc8606856474fbc6ddacc745e43c64be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcdiag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
index 606bd9080e7c..49335a881574 100644
--- a/pkgs/by-name/hc/hcdiag/package.nix
+++ b/pkgs/by-name/hc/hcdiag/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hcdiag";
-  version = "0.5.13";
+  version = "0.5.15";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "hcdiag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OHCxyBA4kCeCwvl8ZM33gLGc19wl7DtZ2gHveNCSAc0=";
+    hash = "sha256-jcdceDDlZCo/F1DI6TYPbNUuHXLTfdu+A2bOC1EYoYg=";
   };
 
-  vendorHash = "sha256-otBZVOc0lS9IFk0w8A4gD+0MVEn35h0uk5Ul9eH9lFw=";
+  vendorHash = "sha256-fzznLAm3dpRkAay75VEr2/HCpaqiU/zHIjcmCFinwh0=";
 
   nativeInstallCheckHooks = [
     versionCheckHook
