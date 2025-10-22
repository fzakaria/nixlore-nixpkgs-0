From: "Sav Tripodi" <42227195+savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gum: add savtrip as maintainer
Date: Wed, 22 Oct 2025 07:51:23 +0000
Message-ID: <454475.patch.ff9390ebaa43@nixpkgs.nixlore.dev>
In-Reply-To: <454475@nixpkgs.nixlore.dev>
References: <454475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454475/commits/ff9390ebaa434a20201f5df8717c61427e84f004
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gum/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/gum/package.nix b/pkgs/by-name/gu/gum/package.nix
index afbcd246a4af..20858d53c588 100644
--- a/pkgs/by-name/gu/gum/package.nix
+++ b/pkgs/by-name/gu/gum/package.nix
@@ -48,7 +48,10 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/gum";
     changelog = "https://github.com/charmbracelet/gum/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ maaslalani ];
+    maintainers = with lib.maintainers; [
+      maaslalani
+      savtrip
+    ];
     mainProgram = "gum";
   };
 }
