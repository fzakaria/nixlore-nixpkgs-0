From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mustache-go: 1.4.1 -> 1.4.2
Date: Wed, 09 Sep 2026 16:19:44 +0000
Message-ID: <561653.patch.98f0f1b695f7@nixpkgs.nixlore.dev>
In-Reply-To: <561653@nixpkgs.nixlore.dev>
References: <561653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561653/commits/98f0f1b695f7a0e3d841b8621352274df6da46b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mustache-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mustache-go/package.nix b/pkgs/by-name/mu/mustache-go/package.nix
index a48d21713c9b..19e266081d67 100644
--- a/pkgs/by-name/mu/mustache-go/package.nix
+++ b/pkgs/by-name/mu/mustache-go/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "mustache-go";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "cbroglie";
     repo = "mustache";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-PBU9p0CpqYCODOebkFuSCFx8eZhgBLgIt2t7CZ9js1k=";
+    hash = "sha256-1Kx3CnNxyRyRixMd49HfVAPQhyxU0qMw/H1mD0ugOdk=";
   };
 
   vendorHash = "sha256-8IuIjowz7NoUUEIuEQ55uvvOT5PsaIJhaNIeZIIaXY4=";
