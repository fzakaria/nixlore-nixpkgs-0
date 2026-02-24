From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sops: update meta.changelog URL
Date: Tue, 24 Feb 2026 13:02:13 +0000
Message-ID: <493655.patch.e88ee810297a@nixpkgs.nixlore.dev>
In-Reply-To: <493655@nixpkgs.nixlore.dev>
References: <493655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493655/commits/e88ee810297ae5eed27dd52be5c212b1c8fe10b4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from .rst to .md as the former only contains this text:

  The changelog can be found in CHANGELOG.md.

(cherry picked from commit b6ad490e1808fd416ae28b9335df4e0c25b1d417)
---
 pkgs/by-name/so/sops/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index 6ab092c0cd15..5a18ec4e07c5 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -62,7 +62,7 @@ buildGoModule (final: {
   meta = {
     homepage = "https://getsops.io/";
     description = "Simple and flexible tool for managing secrets";
-    changelog = "https://github.com/getsops/sops/blob/v${final.version}/CHANGELOG.rst";
+    changelog = "https://github.com/getsops/sops/blob/v${final.version}/CHANGELOG.md";
     mainProgram = "sops";
     maintainers = with lib.maintainers; [
       Scrumplex
