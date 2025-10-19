From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami-gallery: Set mainProgram to kirigami2gallery
Date: Sun, 19 Oct 2025 09:39:00 +0000
Message-ID: <453481.patch.fe1bd33ef92f@nixpkgs.nixlore.dev>
In-Reply-To: <453481@nixpkgs.nixlore.dev>
References: <453481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453481/commits/fe1bd33ef92f130ddfbd8ff711e5a649ee1e06f3
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kirigami-gallery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/kirigami-gallery/default.nix b/pkgs/kde/gear/kirigami-gallery/default.nix
index bb739046baca..6be7d3fcdd89 100644
--- a/pkgs/kde/gear/kirigami-gallery/default.nix
+++ b/pkgs/kde/gear/kirigami-gallery/default.nix
@@ -10,4 +10,6 @@ mkKdeDerivation {
     qtsvg
     qttools
   ];
+
+  meta.mainProgram = "kirigami2gallery";
 }
