From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moonshine: add anish as maintainer
Date: Tue, 28 Jul 2026 02:59:56 +0000
Message-ID: <546531.patch.586cd05a2446@nixpkgs.nixlore.dev>
In-Reply-To: <546531@nixpkgs.nixlore.dev>
References: <546531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546531/commits/586cd05a2446f03d85dc021474eaffb23a14e645
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/moonshine/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index cb8300a51719..4564f66c6f08 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -122,7 +122,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/hgaiser/moonshine";
     changelog = "https://github.com/hgaiser/moonshine/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ neobrain ];
+    maintainers = with lib.maintainers; [
+      neobrain
+      anish
+    ];
     mainProgram = "moonshine";
     platforms = lib.platforms.linux;
   };
