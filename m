From: "Robin Wohlers-Reichel" <robin@entire.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] entire: add squishykid maintainer
Date: Tue, 17 Feb 2026 14:36:16 +0000
Message-ID: <491408.patch.d6a38b2bf3b5@nixpkgs.nixlore.dev>
In-Reply-To: <491408@nixpkgs.nixlore.dev>
References: <491408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491408/commits/d6a38b2bf3b5dd03817009537e13d9767bd9cb82
X-GitHub-Login: squishykid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index 0caa4d3595fc..b726abd4c29f 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -52,7 +52,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/entireio/cli";
     changelog = "https://github.com/entireio/cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sheeeng ];
+    maintainers = with lib.maintainers; [
+      sheeeng
+      squishykid
+    ];
     mainProgram = "entire";
   };
 })
