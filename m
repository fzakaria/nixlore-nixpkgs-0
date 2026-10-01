From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reknife: 1.8.0 -> 1.8.2
Date: Thu, 01 Oct 2026 02:09:36 +0000
Message-ID: <568856.patch.fa97b2fb61c1@nixpkgs.nixlore.dev>
In-Reply-To: <568856@nixpkgs.nixlore.dev>
References: <568856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568856/commits/fa97b2fb61c1cdf6adccabb8723aaad4da596716
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reknife/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reknife/package.nix b/pkgs/by-name/re/reknife/package.nix
index d125bd772915..6df8b9c22902 100644
--- a/pkgs/by-name/re/reknife/package.nix
+++ b/pkgs/by-name/re/reknife/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reknife";
-  version = "1.8.0";
+  version = "1.8.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bl4ckr0ss3";
     repo = "knife";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oloigIVxFpi3DEK4FaAEOzNeho/xWb/NU44Zez/eMmQ=";
+    hash = "sha256-uHYSNKe8CsOBJUO55dNzFJ986h3SdYN/a7K9XOnzfcY=";
   };
 
-  cargoHash = "sha256-eIK4PyzdGV8TSvKa1XUVbtHWU7ZlPMiba/N0DYu7ps8=";
+  cargoHash = "sha256-NbIv7WtWvyeZ0ZwFGPvS57AgBE+7z0mdFu4+NK/+lQE=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
