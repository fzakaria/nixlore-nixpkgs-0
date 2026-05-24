From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendataloader-pdf: Update mvnHash
Date: Sun, 24 May 2026 12:53:23 +0000
Message-ID: <523611.patch.89148f09c448@nixpkgs.nixlore.dev>
In-Reply-To: <523611@nixpkgs.nixlore.dev>
References: <523611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523611/commits/89148f09c44861d7e4a71c889864097e484e909c
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendataloader-pdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opendataloader-pdf/package.nix b/pkgs/by-name/op/opendataloader-pdf/package.nix
index 6acbdc30f293..b619de5ef47c 100644
--- a/pkgs/by-name/op/opendataloader-pdf/package.nix
+++ b/pkgs/by-name/op/opendataloader-pdf/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage rec {
 
   sourceRoot = "${src.name}/java";
 
-  mvnHash = "sha256-op4c5bHt2TY3+aq9oBOhzpyay9Yajo4/Btm0Pscyvzk=";
+  mvnHash = "sha256-jy6JzwuYcZKQXS2z8X/xOZ31j9t6bGWj1O8F+as+nZg=";
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
   nativeBuildInputs = [
