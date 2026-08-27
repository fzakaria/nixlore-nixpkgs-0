From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Thu, 27 Aug 2026 19:19:53 +0000
Message-ID: <557135.patch.205c157b3b91@nixpkgs.nixlore.dev>
In-Reply-To: <557135@nixpkgs.nixlore.dev>
References: <557135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557135/commits/205c157b3b91d78a8352ecd2b1271e4642dbd196
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect

continuation of: #537889

(cherry picked from commit af24e675e55bc4a2e883e8ffd0f1129ab1db7baa)
[backport: restricted to pkgs/by-name/fl/fluxcd-operator-mcp]
Signed-off-by: leigh capili <leigh@null.net>
---
 pkgs/by-name/fl/fluxcd-operator-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
index 09e787515f45..d47e5dfc5548 100644
--- a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "controlplaneio-fluxcd";
-    repo = "fluxcd-operator";
+    repo = "flux-operator";
     tag = "v${finalAttrs.version}";
     hash = "sha256-l+IJtFmVR3WZaFW4aaYjirTqj+X1FGLAVgbA21MHO1k=";
   };
