From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins-updater: add license
Date: Thu, 10 Sep 2026 23:14:08 +0000
Message-ID: <562022.patch.253cc5544b47@nixpkgs.nixlore.dev>
In-Reply-To: <562022@nixpkgs.nixlore.dev>
References: <562022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562022/commits/253cc5544b47aecd473df530964091688711a983
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/utils/updater.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix
index 6f895a9f7655..4f8311ec54cb 100644
--- a/pkgs/applications/editors/vim/plugins/utils/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/updater.nix
@@ -55,5 +55,8 @@ buildPythonApplication {
     export PYTHONPATH=pkgs/applications/editors/vim/plugins:$PYTHONPATH
   '';
 
-  meta.mainProgram = "vim-plugins-updater";
+  meta = {
+    mainProgram = "vim-plugins-updater";
+    license = lib.licenses.mit;
+  };
 }
