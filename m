From: "Timothy Gallion" <timbama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxglove-studio: fix update script
Date: Sun, 23 Aug 2026 20:39:09 +0000
Message-ID: <555852.patch.a7b7615e9830@nixpkgs.nixlore.dev>
In-Reply-To: <555852@nixpkgs.nixlore.dev>
References: <555852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555852/commits/a7b7615e9830bd8372a17830b89ae6e7f5353332
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foxglove-studio/update.sh b/pkgs/by-name/fo/foxglove-studio/update.sh
index d95bb4f04964..d0edfb4e1647 100755
--- a/pkgs/by-name/fo/foxglove-studio/update.sh
+++ b/pkgs/by-name/fo/foxglove-studio/update.sh
@@ -9,7 +9,7 @@ changelog_url="https://docs.foxglove.dev/changelog/tags/foxglove"
 version=$(
   curl -s "$changelog_url" \
   | grep 'Downloads: ' \
-  | grep '<a href="https://get.foxglove.dev/desktop/v' \
+  | grep '<a href=https://get.foxglove.dev/desktop/v' \
   | grep -oP '[0-9]+\.[0-9]+\.[0-9]+' \
   | head -1
 )
