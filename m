From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prose: 0.5.0 -> 0.6.2
Date: Wed, 18 Mar 2026 15:04:33 +0000
Message-ID: <501047.patch.a2726b2536fa@nixpkgs.nixlore.dev>
In-Reply-To: <501047@nixpkgs.nixlore.dev>
References: <501047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501047/commits/a2726b2536fa9237225e358cc4f07b1cc16943bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prose/package.nix b/pkgs/by-name/pr/prose/package.nix
index 3754aa9ef2c7..c8549158d2ef 100644
--- a/pkgs/by-name/pr/prose/package.nix
+++ b/pkgs/by-name/pr/prose/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prose";
-  version = "0.5.0";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "jgdavey";
     repo = "prose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e3NkG05ZKpUmlxO4cJbEvCZbrp7tg9rP0jMCAzYFVCI=";
+    hash = "sha256-YMRCdHDxZ3PMbRn1Ct+oQEMV1TgJa3VIMPVE2lK+tX8=";
   };
 
-  cargoHash = "sha256-6LRQ94ZtnlSCM1pRMhPGDSDEacFEUL0UiQAfoZZ3MMM=";
+  cargoHash = "sha256-DT8ZlH5CG4VDzT5x5OtuRK//IguV8d+6F4vwdhZ/Rns=";
 
   passthru = {
     tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
