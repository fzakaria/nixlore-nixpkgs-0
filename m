From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cine: 1.8.8 -> 1.9.2
Date: Tue, 01 Dec 2026 17:18:02 +0000
Message-ID: <596190.patch.9555cac410aa@nixpkgs.nixlore.dev>
In-Reply-To: <596190@nixpkgs.nixlore.dev>
References: <596190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596190/commits/9555cac410aaf988d88bfa6e42e2537b72436423
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cine/package.nix b/pkgs/by-name/ci/cine/package.nix
index aae50184937f..458c7a37558e 100644
--- a/pkgs/by-name/ci/cine/package.nix
+++ b/pkgs/by-name/ci/cine/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cine";
-  version = "1.8.8";
+  version = "1.9.2";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "diegopvlk";
     repo = "Cine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C8gUFeNVc1UNrbEsuTrwz7prekVkUHjeZ/46/eA0CQI=";
+    hash = "sha256-t+mXer0bw7clXykiY+3u5ta7aDJozD5Upi7Iv+25mIg=";
     fetchSubmodules = true;
   };
 
