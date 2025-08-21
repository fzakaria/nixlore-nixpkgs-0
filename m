From: "quartz" <weirdrock@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rimsort: 1.0.30 -> 1.0.39
Date: Thu, 21 Aug 2025 15:53:59 +0000
Message-ID: <435600.patch.0c1d5f4b0c04@nixpkgs.nixlore.dev>
In-Reply-To: <435600@nixpkgs.nixlore.dev>
References: <435600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435600/commits/0c1d5f4b0c047dcaaed579673d9c2be32852d542
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index d387be7168e0..8e7d095540ba 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -16,13 +16,13 @@
 }:
 let
   pname = "rimsort";
-  version = "1.0.30";
+  version = "1.0.39";
 
   src = fetchFromGitHub {
     owner = "RimSort";
     repo = "RimSort";
     rev = "v${version}";
-    hash = "sha256-f1wYoBC0EbkvYNJHkVuoMukJZMY7eNjCIzJra7/hpLs=";
+    hash = "sha256-p9+8KlqADCq3WtFAvKpemhJCVnk3r4MRAQxjJEtI9bU=";
     fetchSubmodules = true;
   };
 
