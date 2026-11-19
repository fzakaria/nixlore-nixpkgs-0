From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-olm: 1.10.1 -> 1.10.2
Date: Thu, 19 Nov 2026 22:58:50 +0000
Message-ID: <590652.patch.38baf9a8b7fd@nixpkgs.nixlore.dev>
In-Reply-To: <590652@nixpkgs.nixlore.dev>
References: <590652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590652/commits/38baf9a8b7fd04d99758a7eee612ad4643c5e06c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-olm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
index 2b7b7edbbab0..cded8e7df659 100644
--- a/pkgs/by-name/fo/fosrl-olm/package.nix
+++ b/pkgs/by-name/fo/fosrl-olm/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "olm";
-  version = "1.10.1";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "olm";
     tag = finalAttrs.version;
-    hash = "sha256-/FhfpVwBEwx7HoaTzdgqSdN0rd2rqkx/FwC+GWofSlo=";
+    hash = "sha256-Ggf0OJc0NECrWELIQqROEBfwINxNGVfXqeJya5js1Fc=";
   };
 
-  vendorHash = "sha256-L0317eHaf0mt79kcquIh1IN5vVsGn3XyVQC6rdrayPA=";
+  vendorHash = "sha256-Ep4aowzqaD9vZ9rObXZEtUSWpuzxEyonlOC8p8g5HhY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
