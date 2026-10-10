From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.copilot: 0.9.0 -> 0.10.0
Date: Sat, 10 Oct 2026 08:50:19 +0000
Message-ID: <572423.patch.e46cb7fdf709@nixpkgs.nixlore.dev>
In-Reply-To: <572423@nixpkgs.nixlore.dev>
References: <572423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572423/commits/e46cb7fdf7097876dff99cb16c2bc85a9f8dd063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/copilot/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
index 1115f32c61d0..3fed6303e60e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -12,13 +12,13 @@
 }:
 melpaBuild (finalAttrs: {
   pname = "copilot";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "copilot-emacs";
     repo = "copilot.el";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-x2Lzhz8Yi3/EsahkJZ/pJoaJuVb1xIHgNt50qi0ndeo=";
+    sha256 = "sha256-RJQqhTNt9c5xP/3YlYhJWlcgV4zDnQMqLQUK/2Semsw=";
   };
 
   files = ''(:defaults "dist")'';
