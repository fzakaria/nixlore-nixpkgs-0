From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kyverno-chainsaw: add myself as maintainer
Date: Mon, 18 May 2026 07:47:03 +0000
Message-ID: <521477.patch.0ad658b067d3@nixpkgs.nixlore.dev>
In-Reply-To: <521477@nixpkgs.nixlore.dev>
References: <521477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521477/commits/0ad658b067d32c00d6f3cf21e63a3ea4f316bc78
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kyverno-chainsaw/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
index 21170b28911d..0141dc8d9b62 100644
--- a/pkgs/by-name/ky/kyverno-chainsaw/package.nix
+++ b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
@@ -59,6 +59,8 @@ buildGoModule (finalAttrs: {
       * Asserting operators react (or not) the way they should
     '';
     mainProgram = "chainsaw";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      LorenzBischof
+    ];
   };
 })
