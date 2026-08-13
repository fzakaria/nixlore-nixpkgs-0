From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freecad: set `meta.mainProgram`
Date: Thu, 13 Aug 2026 08:04:22 +0000
Message-ID: <552174.patch.78747c321e6a@nixpkgs.nixlore.dev>
In-Reply-To: <552174@nixpkgs.nixlore.dev>
References: <552174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552174/commits/78747c321e6a6f6b38ca437e3ce41e11fd34ec31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfb33d7ba60526373aaefcfa473f38edb1452ebf)
---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index db050e4daf3a..5b92344dd86a 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -202,6 +202,7 @@ freecad-utils.makeCustomizable (
         grimmauld
       ];
       platforms = lib.platforms.linux;
+      mainProgram = "freecad";
     };
   })
 )
