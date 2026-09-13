From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] emacs.pkgs.mu4e-autotask: add dependency mu4e to fix build
Date: Sun, 13 Sep 2026 04:10:42 +0000
Message-ID: <562769.patch.c0688a3abbf1@nixpkgs.nixlore.dev>
In-Reply-To: <562769@nixpkgs.nixlore.dev>
References: <562769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562769/commits/c0688a3abbf10245a3cbf443a9f596e864267502
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 3b751d53d1fb..ff1f40cfee7e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1401,6 +1401,8 @@ let
 
           mu4e-alert = addPackageRequires super.mu4e-alert [ self.mu4e ];
 
+          mu4e-autotask = addPackageRequires super.mu4e-autotask [ self.mu4e ];
+
           mu4e-column-faces = addPackageRequires super.mu4e-column-faces [ self.mu4e ];
 
           mu4e-conversation = addPackageRequires super.mu4e-conversation [ self.mu4e ];
