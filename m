From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gum: add savtrip as maintainer
Date: Thu, 23 Oct 2025 07:25:25 +0000
Message-ID: <454805.patch.f19caec025a2@nixpkgs.nixlore.dev>
In-Reply-To: <454805@nixpkgs.nixlore.dev>
References: <454805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454805/commits/f19caec025a2b849442aae384f73705ebe1c72b1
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
