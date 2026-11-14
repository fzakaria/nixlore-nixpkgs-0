From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-sizer: 1.5.0 -> 1.6.0
Date: Sat, 14 Nov 2026 01:09:28 +0000
Message-ID: <587922.patch.d0c9cdb285b9@nixpkgs.nixlore.dev>
In-Reply-To: <587922@nixpkgs.nixlore.dev>
References: <587922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587922/commits/d0c9cdb285b9933903054006e0bd6e9ef103591b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sizer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-sizer/package.nix b/pkgs/by-name/gi/git-sizer/package.nix
index 60e32e656243..43983da9b142 100644
--- a/pkgs/by-name/gi/git-sizer/package.nix
+++ b/pkgs/by-name/gi/git-sizer/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-sizer";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "git-sizer";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-On7QBTzKfnuuzwMQ8m1odxGqfIKL+EDg5V05Kxuhmqw=";
+    sha256 = "sha256-bY7Es7aE/UsiTrZkR6+gCuTukMaLML5l6k8DWWUnlCc=";
   };
 
-  vendorHash = "sha256-oRlsD99XiI/0ZWibjyRcycmGab+vMbXrV5hIdIyUDYg=";
+  vendorHash = "sha256-Lt1BFnZaN3sffYzyXL6bRIVp3hoQlQoNxZS9tOXLTus=";
 
   ldflags = [
     "-s"
