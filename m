From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdwatch: Added vimlinuz as a maintainer
Date: Fri, 22 May 2026 07:22:09 +0000
Message-ID: <522937.patch.d424e17c9852@nixpkgs.nixlore.dev>
In-Reply-To: <522937@nixpkgs.nixlore.dev>
References: <522937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522937/commits/d424e17c9852dc660f65a19265addfe347dbfced
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdwatch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
index a64550ac8a58..f8950e7fe4fc 100644
--- a/pkgs/by-name/md/mdwatch/package.nix
+++ b/pkgs/by-name/md/mdwatch/package.nix
@@ -29,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/vimlinuz/mdwatch";
     changelog = "https://github.com/vimlinuz/mdwatch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ x123 ];
+    maintainers = with lib.maintainers; [
+      x123
+      vimlinuz
+    ];
     mainProgram = "mdwatch";
   };
 })
