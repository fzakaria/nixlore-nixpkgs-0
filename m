From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/77] nrfutil: drop `x86_64-darwin` mention in update script
Date: Sun, 12 Jul 2026 19:59:12 +0000
Message-ID: <541166.patch.380fb2275468@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/380fb22754682a52b2976ac18eaca019cd543a98
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/nr/nrfutil/update.sh b/pkgs/by-name/nr/nrfutil/update.sh
index 72bb4763a361..c8329f892aec 100755
--- a/pkgs/by-name/nr/nrfutil/update.sh
+++ b/pkgs/by-name/nr/nrfutil/update.sh
@@ -17,7 +17,6 @@ declare -a packages
 architectures["x86_64-linux"]="x86_64-unknown-linux-gnu"
 architectures["aarch64-linux"]="aarch64-unknown-linux-gnu"
 # NOTE: segger-jlink is not yet packaged for darwin
-# architectures["x86_64-darwin"]="x86_64-apple-darwin"
 # architectures["aarch64-darwin"]="aarch64-apple-darwin"
 
 packages=(
