From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ray: delete binary-hashes.nix before writing into it
Date: Fri, 19 Sep 2025 20:43:06 +0000
Message-ID: <444435.patch.15a0152b3d5a@nixpkgs.nixlore.dev>
In-Reply-To: <444435@nixpkgs.nixlore.dev>
References: <444435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444435/commits/15a0152b3d5ad8ad36045e980f08ed2991363b8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ray/prefetch.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ray/prefetch.sh b/pkgs/development/python-modules/ray/prefetch.sh
index e91ca7d77f8f..459cdd8b1acf 100755
--- a/pkgs/development/python-modules/ray/prefetch.sh
+++ b/pkgs/development/python-modules/ray/prefetch.sh
@@ -3,7 +3,7 @@
 
 outfile="ray-hashes.nix"
 # Clear file
-echo "" >$outfile
+rm -f $outfile
 
 prefetch() {
     package_attr="python${1}Packages.ray"
