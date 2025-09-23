From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vscode/extensions/update_installed_exts.sh: remove -X GET, which is entirely superfluous, as far as I can tell
Date: Tue, 23 Sep 2025 09:15:46 +0000
Message-ID: <445468.patch.90087b17d37d@nixpkgs.nixlore.dev>
In-Reply-To: <445468@nixpkgs.nixlore.dev>
References: <445468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445468/commits/90087b17d37d3f8549be20b6c1ae6583acc705d5
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/update_installed_exts.sh           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index 6401fd12296f..32043e9ff429 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -44,7 +44,6 @@ function get_vsixpkg() {
     curl \
         --silent --show-error \
         --fail \
-        -X GET \
         -o "$EXTTMP/$N.zip" "$URL" \
     || {
         if (($? > 128))
