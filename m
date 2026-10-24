From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.11.6 -> 2.11.7
Date: Sat, 24 Oct 2026 20:05:55 +0000
Message-ID: <578482.patch.bd0e369c7d6e@nixpkgs.nixlore.dev>
In-Reply-To: <578482@nixpkgs.nixlore.dev>
References: <578482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578482/commits/bd0e369c7d6e0ad1ccfa58d90e861b285268c1da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/muffet/package.nix b/pkgs/by-name/mu/muffet/package.nix
index 618a34d61f57..b59d2da9d6ee 100644
--- a/pkgs/by-name/mu/muffet/package.nix
+++ b/pkgs/by-name/mu/muffet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "muffet";
-  version = "2.11.6";
+  version = "2.11.7";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UHe3sAulnd1rKIAb28grR9SXs/9V3uj9tdpw5evAvwI=";
+    hash = "sha256-qPURL4sF52pbmZ+NqQjeIMetef7Kz8OLeyLkHFHvHlM=";
   };
 
-  vendorHash = "sha256-GoecaFFd+F4fksluLuNCljFZsloPj+lpI0fdQBx9MjY=";
+  vendorHash = "sha256-RwWiLYaoSUvEY5kzKCvW1gp4EVlrZW/8Lmfi+YV9Lec=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
