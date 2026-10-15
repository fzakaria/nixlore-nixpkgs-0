From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wander: 1.1.0 -> 1.1.2
Date: Thu, 15 Oct 2026 13:19:06 +0000
Message-ID: <574453.patch.0511f7177c69@nixpkgs.nixlore.dev>
In-Reply-To: <574453@nixpkgs.nixlore.dev>
References: <574453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574453/commits/0511f7177c69590e2417b0455b7656fd19ce37c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wander/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wander/package.nix b/pkgs/by-name/wa/wander/package.nix
index 5ec3d872e1ed..cbe16d28229b 100644
--- a/pkgs/by-name/wa/wander/package.nix
+++ b/pkgs/by-name/wa/wander/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wander";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "robinovitch61";
     repo = "wander";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1+bKdIAWdg/+5FBDbtvjDV0xpZ5jot3y6F+KuLO9WVk=";
+    sha256 = "sha256-PBeEb0WJFflhN/DzW5mqnqlvE8BWLEbqkZGfWSbFEFE=";
   };
 
   vendorHash = "sha256-0S8tzP5yNUrH6fp+v7nbUPTMWzYXyGw+ZNcXkSN+tWY=";
