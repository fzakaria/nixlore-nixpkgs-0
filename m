From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emacs: update comment in withPackages test
Date: Tue, 28 Jul 2026 00:54:56 +0000
Message-ID: <546506.patch.65024d4c37b0@nixpkgs.nixlore.dev>
In-Reply-To: <546506@nixpkgs.nixlore.dev>
References: <546506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546506/commits/65024d4c37b0422997f7e132195669c04cf6f854
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/with-packages.el   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 4dc18f605787..a536a172c6b0 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -77,7 +77,7 @@ Return t if the test passes.  Otherwise, return nil."
                  (string-trim (buffer-substring-no-properties (point-min) (point-max)))))
              (funcall-in-non-batch-emacs (function-name)
                (eval-in-non-batch-emacs (format "(%s)" function-name))))
-    ;; Load with-packages in the non-batch Emacs in case needed.
+    ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
     (eval-in-non-batch-emacs "(require 'with-packages)")
     (not (string= (format "%s" nil)
                   ;; Run the non-batch test.  Return non-nil, as string, if it passes.
