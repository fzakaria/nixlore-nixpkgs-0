From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] kdePackages.plasma-workspace: add `doc` output
Date: Fri, 05 Jun 2026 03:11:09 +0000
Message-ID: <528199.patch.e0564091087b@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/e0564091087bf8cf7a76a1a2904d566d3264d60c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-workspace/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 0a02c8e424cd..46130b06416f 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -47,6 +47,7 @@ mkKdeDerivation {
     "out"
     "dev"
     "devtools"
+    "doc"
     "sessions"
   ];
 
