From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgpt: 2.16.0 -> 2.17.0
Date: Sun, 06 Dec 2026 21:49:48 +0000
Message-ID: <598478.patch.25a04a3868ba@nixpkgs.nixlore.dev>
In-Reply-To: <598478@nixpkgs.nixlore.dev>
References: <598478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598478/commits/25a04a3868bae17bc394341f1426ed3121f095ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgpt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index 30fc59503182..70b06a8b5cdb 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tgpt";
-  version = "2.16.0";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "tgpt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pEJAdpRZIhxTMDIfEmh+el4Uq7Qm6MISqXfU3Daqx74=";
+    hash = "sha256-6+0JtR4nN9xzvwaIX0ml6NQF/H2i+HGCORurmpyI8lk=";
   };
 
-  vendorHash = "sha256-kZkOTu8a5DxifutBJz8EO+5yK9vt0HYzYtmy5Z8hFIA=";
+  vendorHash = "sha256-DgoQLgBiYaTHcpY/NscgHjUBzZ065EAdhEc3EYEAJvk=";
 
   buildInputs = [ libx11 ];
 
