From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: 1.25.4 -> 1.25.5
Date: Mon, 26 Oct 2026 15:38:58 +0000
Message-ID: <579279.patch.47637a468671@nixpkgs.nixlore.dev>
In-Reply-To: <579279@nixpkgs.nixlore.dev>
References: <579279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579279/commits/47637a4686719217e7a44927f933269edb07244f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index fdc7942dd230..4c98a8898fd6 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -20,13 +20,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "ddev";
-  version = "1.25.4";
+  version = "1.25.5";
 
   src = fetchFromGitHub {
     owner = "ddev";
     repo = "ddev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zib7Z6BjT4NaxoRskhOKoUivq8yT3bzAI1B8Bzcy2BI=";
+    hash = "sha256-nc361cyYVOWCTLh1YsAXSFL3zTcctaOLfUkNhvs0wlQ=";
   };
 
   postPatch = ''
