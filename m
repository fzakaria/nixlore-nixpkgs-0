From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.11.7 -> 2.11.8
Date: Tue, 10 Nov 2026 08:17:30 +0000
Message-ID: <585991.patch.dd3c8ffbf414@nixpkgs.nixlore.dev>
In-Reply-To: <585991@nixpkgs.nixlore.dev>
References: <585991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585991/commits/dd3c8ffbf4143ce56827b6468ddcfac500e04909
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/muffet/package.nix b/pkgs/by-name/mu/muffet/package.nix
index b59d2da9d6ee..cb11b3cedb5b 100644
--- a/pkgs/by-name/mu/muffet/package.nix
+++ b/pkgs/by-name/mu/muffet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "muffet";
-  version = "2.11.7";
+  version = "2.11.8";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qPURL4sF52pbmZ+NqQjeIMetef7Kz8OLeyLkHFHvHlM=";
+    hash = "sha256-UQwT8oil23hDXSkCKchcxM9+i5zf7Vdoz7bWugPvswA=";
   };
 
-  vendorHash = "sha256-RwWiLYaoSUvEY5kzKCvW1gp4EVlrZW/8Lmfi+YV9Lec=";
+  vendorHash = "sha256-/tiIh5WT22mEo+N8UpWCGyIgPo0L1dLy9MojH2ShP9c=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
