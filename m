From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] stylua: add figsoda to maintainers
Date: Sun, 15 Feb 2026 16:53:46 +0000
Message-ID: <490745.patch.131af476d81f@nixpkgs.nixlore.dev>
In-Reply-To: <490745@nixpkgs.nixlore.dev>
References: <490745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490745/commits/131af476d81fc8807bbc26f82d97654968ae046f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c344de49a0031003e443f9b7e685fa0f82294a98)
---
 pkgs/by-name/st/stylua/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stylua/package.nix b/pkgs/by-name/st/stylua/package.nix
index 33f3265bfd5f..c44e162bbd7d 100644
--- a/pkgs/by-name/st/stylua/package.nix
+++ b/pkgs/by-name/st/stylua/package.nix
@@ -42,7 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/johnnymorganz/stylua";
     changelog = "https://github.com/johnnymorganz/stylua/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mpl20;
-    maintainers = [ lib.maintainers.LunNova ];
+    maintainers = with lib.maintainers; [
+      LunNova
+      figsoda
+    ];
     mainProgram = "stylua";
   };
 })
