From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/77] box-cli: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:48 +0000
Message-ID: <541166.patch.6fa658d67318@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/6fa658d6731875606531c29a01654944ba631c9f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box-cli/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bo/box-cli/update.sh b/pkgs/by-name/bo/box-cli/update.sh
index 3656eb168b46..093689c68b3f 100755
--- a/pkgs/by-name/bo/box-cli/update.sh
+++ b/pkgs/by-name/bo/box-cli/update.sh
@@ -32,7 +32,6 @@ echo "Updating box-cli from $old_version to $version"
 declare -A platforms=(
     [x86_64-linux]="box-linux-x64"
     [aarch64-linux]="box-linux-arm64"
-    [x86_64-darwin]="box-darwin-x64"
     [aarch64-darwin]="box-darwin-arm64"
 )
 
