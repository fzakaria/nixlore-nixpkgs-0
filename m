From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] skypilot: add daspk04 to maintainers
Date: Sun, 19 Apr 2026 22:26:52 +0000
Message-ID: <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
In-Reply-To: <511582@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582/commits/be48fe65306b17ff5712f2f8f0e3fdf30c97ac90
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skypilot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
index 80319b78edfb..d48db1649d1a 100644
--- a/pkgs/by-name/sk/skypilot/package.nix
+++ b/pkgs/by-name/sk/skypilot/package.nix
@@ -247,7 +247,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/skypilot-org/skypilot";
     changelog = "https://github.com/skypilot-org/skypilot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ seanrmurphy ];
+    maintainers = with lib.maintainers; [
+      seanrmurphy
+      daspk04
+    ];
     mainProgram = "sky";
   };
 })
