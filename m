From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Thu, 27 Aug 2026 19:20:05 +0000
Message-ID: <557136.patch.73b9f2ada4b8@nixpkgs.nixlore.dev>
In-Reply-To: <557136@nixpkgs.nixlore.dev>
References: <557136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557136/commits/73b9f2ada4b8071e5df5889d8d016c4139f4c80c
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect

continuation of: #537889

(cherry picked from commit af24e675e55bc4a2e883e8ffd0f1129ab1db7baa)
[backport: restricted to pkgs/by-name/fl/fluxcd-operator]
Signed-off-by: leigh capili <leigh@null.net>
---
 pkgs/by-name/fl/fluxcd-operator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
index 6e6cf8bcd6b3..532f254a30be 100644
--- a/pkgs/by-name/fl/fluxcd-operator/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "controlplaneio-fluxcd";
-    repo = "fluxcd-operator";
+    repo = "flux-operator";
     tag = "v${finalAttrs.version}";
     hash = "sha256-l+IJtFmVR3WZaFW4aaYjirTqj+X1FGLAVgbA21MHO1k=";
   };
