From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.9.9 -> 4.9.10
Date: Mon, 30 Nov 2026 04:45:55 +0000
Message-ID: <595378.patch.f207b1c188c1@nixpkgs.nixlore.dev>
In-Reply-To: <595378@nixpkgs.nixlore.dev>
References: <595378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595378/commits/f207b1c188c1dec7e7197ed8c1153f7f10232e7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index 30fa55550573..46890257e662 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -59,13 +59,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickemu";
-  version = "4.9.9";
+  version = "4.9.10";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
     tag = finalAttrs.version;
-    hash = "sha256-HFq3oYz6KQcq3P92bTg2O5XFtZZcZBfiCOOJSfnV1ro=";
+    hash = "sha256-WtU6o5ZCn5X2KmTsQjzc5wqyvH3Y1dgx1D7sOXLDTb8=";
   };
 
   postPatch = ''
