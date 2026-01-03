From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scdl: 2.12.4 -> 3.0.1
Date: Sat, 03 Jan 2026 22:08:38 +0000
Message-ID: <476720.patch.79c9dc3b13c3@nixpkgs.nixlore.dev>
In-Reply-To: <476720@nixpkgs.nixlore.dev>
References: <476720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476720/commits/79c9dc3b13c3657b8b328ad73d4e2237054fef3a
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scdl-org/scdl/compare/v2.12.4...v3.0.1

Following dependencies from [pyproject.toml](https://github.com/scdl-org/scdl/compare/v2.12.4...v3.0.1#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711)
---
 pkgs/by-name/sc/scdl/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
index 564390ad4892..2d73b6884c35 100644
--- a/pkgs/by-name/sc/scdl/package.nix
+++ b/pkgs/by-name/sc/scdl/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "scdl";
-  version = "2.12.4";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-5+3ok7UcJEdUW45bdPGkkvk+k/NYIpEi0URNuQ6e0vk=";
+    hash = "sha256-cbNXSMH4UpRyG7U5Csu3ITtS7vp3xM/yVdyYReLcHIU=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -20,12 +20,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     docopt-ng
     mutagen
-    termcolor
-    requests
-    tqdm
-    pathvalidate
     soundcloud-v2
-    filelock
+    yt-dlp
   ];
 
   # Ensure ffmpeg is available in $PATH:
