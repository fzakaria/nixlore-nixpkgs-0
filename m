From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coc-sumneko-lua: fix updateScript
Date: Sat, 08 Nov 2025 05:06:37 +0000
Message-ID: <459666.patch.bcc277b70b33@nixpkgs.nixlore.dev>
In-Reply-To: <459666@nixpkgs.nixlore.dev>
References: <459666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459666/commits/bcc277b70b33d0fe91948d19f288551678f91a43
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-sumneko-lua/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-sumneko-lua/update.sh b/pkgs/by-name/co/coc-sumneko-lua/update.sh
index 10b819ed9323..5634158b4792 100755
--- a/pkgs/by-name/co/coc-sumneko-lua/update.sh
+++ b/pkgs/by-name/co/coc-sumneko-lua/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nodejs nix-update git curl
+#!nix-shell -i bash -p bash nodejs nix-update git curl jq
 
 WORKDIR=$(mktemp -d)
 PACKAGE_DIR="$(realpath "$(dirname "$0")")"
