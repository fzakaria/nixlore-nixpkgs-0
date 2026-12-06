From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nezha-agent: 2.5.0 -> 2.5.1
Date: Sun, 06 Dec 2026 06:03:05 +0000
Message-ID: <598215.patch.eb10f3ed25ad@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/eb10f3ed25ad40d5b5ef149a9563bab0cb65e36f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index 40a784c0fa56..94d246219c76 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DW82DWoUTPfT/yGiim++uAwBpOdIZpgs1bo9DKKtjzY=";
+    hash = "sha256-EC83gxPs9OHC7qp5QSEz8oqxAQhihS6o9vB9omjs5/g=";
   };
 
-  vendorHash = "sha256-/P2emb7AgKQz7tOnnsKm5udmxduqgdbYB97x6QkdDBU=";
+  vendorHash = "sha256-eqw8bWSxWpXZf0g+V92J5pApDouiwUPzAhp6nQtEQ8s=";
 
   ldflags = [
     "-s"
