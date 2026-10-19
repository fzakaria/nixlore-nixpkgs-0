From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.all-the-icons: add fonts dependency
Date: Mon, 19 Oct 2026 17:11:13 +0000
Message-ID: <576050.patch.456ebf41b4e0@nixpkgs.nixlore.dev>
In-Reply-To: <576050@nixpkgs.nixlore.dev>
References: <576050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576050/commits/456ebf41b4e04b0eb86252a51013b536acbad9c2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 2c66d7250aa2..db8bf70777f7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -776,6 +776,8 @@ let
           # https://github.com/gergelypolonkai/alert-termux/issues/2
           alert-termux = addPackageRequires super.alert-termux [ self.alert ];
 
+          all-the-icons = addPackageRequires super.all-the-icons [ pkgs.emacs-all-the-icons-fonts ];
+
           # https://github.com/magnars/angular-snippets.el/issues/7
           angular-snippets = addPackageRequires super.angular-snippets [ self.yasnippet ];
 
