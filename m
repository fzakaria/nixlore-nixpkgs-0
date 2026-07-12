From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/77] unison-ucm: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:06 +0000
Message-ID: <541166.patch.a474ae29776a@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/a474ae29776a516732673a6f8c418180bfc15889
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unison-ucm/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/un/unison-ucm/update.sh b/pkgs/by-name/un/unison-ucm/update.sh
index e840fbf9d779..365866f1766c 100755
--- a/pkgs/by-name/un/unison-ucm/update.sh
+++ b/pkgs/by-name/un/unison-ucm/update.sh
@@ -28,7 +28,6 @@ sed -i "s/version = \"$current_version\";/version = \"$version\";/" package.nix
 # Define platforms and their corresponding URL suffixes
 declare -A platforms=(
     ["aarch64-darwin"]="ucm-macos-arm64.tar.gz"
-    ["x86_64-darwin"]="ucm-macos-x64.tar.gz"
     ["aarch64-linux"]="ucm-linux-arm64.tar.gz"
     ["x86_64-linux"]="ucm-linux-x64.tar.gz"
 )
