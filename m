From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] anubis: don't update to pre-releases
Date: Sat, 19 Jul 2025 13:19:22 +0000
Message-ID: <426666.patch.e7f4106c4045@nixpkgs.nixlore.dev>
In-Reply-To: <426666@nixpkgs.nixlore.dev>
References: <426666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426666/commits/e7f4106c4045e185f1fdeaed60f3a28877de5691
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0e8b75c6bf2bf0b8b4ba2a6dba3d093a271edd2)
---
 pkgs/by-name/an/anubis/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anubis/update.sh b/pkgs/by-name/an/anubis/update.sh
index 62f67a857d0c..fa62b90b82cc 100755
--- a/pkgs/by-name/an/anubis/update.sh
+++ b/pkgs/by-name/an/anubis/update.sh
@@ -3,6 +3,6 @@
 
 set -euo pipefail
 
-nix-update anubis --src-only
+nix-update anubis --src-only --version-regex='^v(\d+\.\d+\.\d+)$'
 nix-update anubis.xess --version=skip
 nix-update anubis --version=skip
