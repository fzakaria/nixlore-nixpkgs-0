From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] zxing: improve help output
Date: Sun, 21 Dec 2025 10:05:12 +0000
Message-ID: <472926.patch.44127c9ff558@nixpkgs.nixlore.dev>
In-Reply-To: <472926@nixpkgs.nixlore.dev>
References: <472926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472926/commits/44127c9ff5584fc269f569e084ce2ba27c73c381
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing/zxing.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxing/zxing.sh b/pkgs/by-name/zx/zxing/zxing.sh
index a38558d87026..40a416946aa0 100644
--- a/pkgs/by-name/zx/zxing/zxing.sh
+++ b/pkgs/by-name/zx/zxing/zxing.sh
@@ -9,8 +9,8 @@ case "$choice" in
         zxing-cmdline-runner "$@";
         ;;
     help | usage | --help | --usage | -h)
-        zxing read;
-        zxing write;
+        zxing read --help;
+        zxing write --help;
         ;;
     *)
         zxing read "$choice" "$@"
