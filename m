From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] emacs: remove unused function parameter and outdated TODO comment
Date: Tue, 03 Mar 2026 17:08:11 +0000
Message-ID: <496276.patch.b301f00ed4fb@nixpkgs.nixlore.dev>
In-Reply-To: <496276@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276/commits/b301f00ed4fb1757c580eebfe8bb936ad7682024
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/update-from-overlay.py        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
index f048d6cd42fc..224a4c2ef40e 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
@@ -126,7 +126,6 @@ def main(
             sha,
             datestring=datestring,
             emacs_overlay=emacs_overlay,
-            here_directory=here_directory,
         )
 
 
@@ -203,7 +202,6 @@ def check_fileset(
         env["NIXPKGS_ALLOW_BROKEN"] = "1"
 
         logging.info(f"Testing {nix_attr}")
-        # TODO: capture the output (to put it in the logfile).
         result = subprocess.run(
             cmdline, capture_output=True, text=True, check=True, env=env
         )
@@ -220,7 +218,6 @@ def commit_fileset(
     sha: str,
     datestring: str,
     emacs_overlay: EmacsOverlay,
-    here_directory: HereDirectory,
 ) -> None:
     """Commit the fileset.
 
