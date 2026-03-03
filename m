From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] emacs: improve git commit message in update-from-overlay.py
Date: Tue, 03 Mar 2026 17:08:07 +0000
Message-ID: <496276.patch.554bc681f857@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/554bc681f85734236550cbd1d32ddb1fbba1de2f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/update-from-overlay.py         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index 86db48a60b65..32fa3b55b8d5 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -262,7 +262,7 @@ def commit_fileset(
 
     if result_verify.returncode != 0:
         attrs = ", ".join(nix_attrs)
-        commit_message = f"""{attrs}: Updated at {datestring} (from emacs-overlay)
+        commit_message = f"""{attrs}: update on {datestring} (from emacs-overlay)
 
 emacs-overlay commit: {sha}
 """
