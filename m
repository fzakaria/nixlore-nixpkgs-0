From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emacs.pkgs.procress: fix build
Date: Fri, 10 Oct 2025 05:02:14 +0000
Message-ID: <450556.patch.94797e690d1d@nixpkgs.nixlore.dev>
In-Reply-To: <450556@nixpkgs.nixlore.dev>
References: <450556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450556/commits/94797e690d1d52c305f2972197a493010c2e2e00
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 1f38b7b84064..246786989209 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1629,6 +1629,8 @@ let
 
           preview-dvisvgm = mkHome super.preview-dvisvgm;
 
+          procress = mkHome super.procress;
+
           # https://github.com/micdahl/projectile-trailblazer/issues/4
           projectile-trailblazer = addPackageRequires super.projectile-trailblazer [ self.projectile-rails ];
 
