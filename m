From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] rinf_cli: fix homepage
Date: Fri, 25 Sep 2026 22:33:53 +0000
Message-ID: <566990.patch.fd2e76de2c66@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/fd2e76de2c6650c4af1462271d535441b20c8fcd
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rinf_cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
index da62fb684284..78249c9cbb14 100644
--- a/pkgs/by-name/ri/rinf_cli/package.nix
+++ b/pkgs/by-name/ri/rinf_cli/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Framework for creating cross-platform Rust apps leveraging Flutter";
-    homepage = "https://rinf.cunarist.com";
+    homepage = "https://cunarist.github.io/rinf";
     changelog = "https://github.com/cunarist/rinf/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Noah765 ];
