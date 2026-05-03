From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] infra: fix changelog
Date: Sun, 03 May 2026 09:50:52 +0000
Message-ID: <516067.patch.3ad9edc98622@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/3ad9edc98622ba2d4093e62092951ead89ac856a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes moved from a changelog file to GitHub releases
---
 pkgs/by-name/in/infra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/infra/package.nix b/pkgs/by-name/in/infra/package.nix
index acbbe96a6902..f45703cc7665 100644
--- a/pkgs/by-name/in/infra/package.nix
+++ b/pkgs/by-name/in/infra/package.nix
@@ -27,7 +27,7 @@ buildGoModule rec {
   meta = {
     description = "Manages access to infrastructure such as Kubernetes";
     homepage = "https://github.com/infrahq/infra";
-    changelog = "https://github.com/infrahq/infra/raw/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/infrahq/infra/releases/tag/v${version}";
     license = lib.licenses.elastic20;
     mainProgram = "infra";
   };
