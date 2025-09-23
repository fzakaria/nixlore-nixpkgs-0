From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode/extensions/update_installed_exts.sh: use [[ ]] instead of [ ] (shellcheck suggestion)
Date: Tue, 23 Sep 2025 09:15:43 +0000
Message-ID: <445468.patch.03b52fe82d4b@nixpkgs.nixlore.dev>
In-Reply-To: <445468@nixpkgs.nixlore.dev>
References: <445468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445468/commits/03b52fe82d4bb57ef6e459e05d9e4050ac387808
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/update_installed_exts.sh        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index f45bc5c7f9b0..d86b6019fab4 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -69,13 +69,13 @@ EOF
 }
 
 # See if we can find our `code` binary somewhere.
-if [ $# -ne 0 ]; then
+if [[ $# -ne 0 ]]; then
     CODE=$1
 else
     CODE=$(command -v code || command -v codium)
 fi
 
-if [ -z "$CODE" ]; then
+if [[ -z "$CODE" ]]; then
     # Not much point continuing.
     fail "VSCode executable not found"
 fi
