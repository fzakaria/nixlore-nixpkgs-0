From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zensical: add maintainer
Date: Mon, 09 Nov 2026 23:17:44 +0000
Message-ID: <585771.patch.c6d0bf9325ab@nixpkgs.nixlore.dev>
In-Reply-To: <585771@nixpkgs.nixlore.dev>
References: <585771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585771/commits/c6d0bf9325ababcb8117163531a9f7a0a78ca8f0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zensical/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 387cbd0b0d4c..5c3b0cfe125b 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -69,7 +69,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://zensical.org";
     changelog = "https://github.com/zensical/zensical/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aljazerzen ];
+    maintainers = with lib.maintainers; [
+      aljazerzen
+      zowoq
+    ];
     mainProgram = "zensical";
   };
 })
