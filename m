From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeWrapper: shebang had space "#! /nix/store/..."
Date: Wed, 05 Nov 2025 10:08:43 +0000
Message-ID: <458775.patch.8c2f8b9f9681@nixpkgs.nixlore.dev>
In-Reply-To: <458775@nixpkgs.nixlore.dev>
References: <458775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458775/commits/8c2f8b9f9681b054b1568ca4b5cbdd8e414c2ca3
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 0fb5aac50a7a..c743daf41190 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -115,7 +115,7 @@ makeShellWrapper() {
 
     mkdir -p "$(dirname "$wrapper")"
 
-    echo "#! @shell@ -e" > "$wrapper"
+    echo "#!@shell@ -e" > "$wrapper"
 
     params=("$@")
     for ((n = 2; n < ${#params[*]}; n += 1)); do
