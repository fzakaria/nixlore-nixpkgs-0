From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libreoffice.updateScript: drop obsolete comment
Date: Fri, 11 Sep 2026 10:45:13 +0000
Message-ID: <562239.patch.3fe53bc18057@nixpkgs.nixlore.dev>
In-Reply-To: <562239@nixpkgs.nixlore.dev>
References: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239/commits/3fe53bc18057aad9f8f270d5bf3b04025c217dd6
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/update.sh | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/update.sh b/pkgs/applications/office/libreoffice/update.sh
index 7860a10ace78..8d431521a0ea 100755
--- a/pkgs/applications/office/libreoffice/update.sh
+++ b/pkgs/applications/office/libreoffice/update.sh
@@ -30,9 +30,6 @@ cd "$(dirname $fname)/src-$variant"
 
 case $variant in
 (stable)
-    # The pup command prints both fresh and still versions one after another, and
-    # we use either head -1 or tail -1 to get the right version, per the if elif
-    # above.
     version_major="$(curl --silent https://www.libreoffice.org/download/ |\
         pup '.version_heading' 'text{}' | xargs)"
     echoerr got from website ${variant}_version "[[$version_major]]"
