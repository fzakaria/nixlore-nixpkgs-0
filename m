From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] woodpecker-plugin-git: add marcusramberg to maintainers
Date: Sun, 12 Oct 2025 22:54:39 +0000
Message-ID: <451490.patch.7d261be146ee@nixpkgs.nixlore.dev>
In-Reply-To: <451490@nixpkgs.nixlore.dev>
References: <451490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451490/commits/7d261be146eeb33bd4a2ff528c7f46edc0fcc74b
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woodpecker-plugin-git/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/woodpecker-plugin-git/package.nix b/pkgs/by-name/wo/woodpecker-plugin-git/package.nix
index 74e6a9efcad7..c36584680e10 100644
--- a/pkgs/by-name/wo/woodpecker-plugin-git/package.nix
+++ b/pkgs/by-name/wo/woodpecker-plugin-git/package.nix
@@ -38,6 +38,9 @@ buildGoModule rec {
     changelog = "https://github.com/woodpecker-ci/plugin-git/releases/tag/${version}";
     license = lib.licenses.asl20;
     mainProgram = "plugin-git";
-    maintainers = with lib.maintainers; [ ambroisie ];
+    maintainers = with lib.maintainers; [
+      ambroisie
+      marcusramberg
+    ];
   };
 }
