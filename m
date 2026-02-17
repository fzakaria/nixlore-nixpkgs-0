From: "Robin Wohlers-Reichel" <robin@entire.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] entire: fix changelog link
Date: Tue, 17 Feb 2026 14:36:17 +0000
Message-ID: <491408.patch.b7f1097d4111@nixpkgs.nixlore.dev>
In-Reply-To: <491408@nixpkgs.nixlore.dev>
References: <491408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491408/commits/b7f1097d411161d3531a54a12d969ed6991ad174
X-GitHub-Login: squishykid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index b726abd4c29f..d7683871049f 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
       of how code was written in your repo.
     '';
     homepage = "https://github.com/entireio/cli";
-    changelog = "https://github.com/entireio/cli/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/entireio/cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sheeeng
