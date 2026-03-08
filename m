From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: 0.53.6 -> 0.54.4
Date: Sun, 08 Mar 2026 09:14:40 +0000
Message-ID: <497844.patch.6ddc34c717cb@nixpkgs.nixlore.dev>
In-Reply-To: <497844@nixpkgs.nixlore.dev>
References: <497844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497844/commits/6ddc34c717cb347f1b207e4e1a8faa7a9db28613
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changedetection-io/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 5ea42955ee64..7f513f7875e4 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "changedetection-io";
-  version = "0.53.6";
+  version = "0.54.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
     tag = version;
-    hash = "sha256-j7Dw6PLGt955wfQNriRHGtsJzCd50xpHJK0fqVvzIY4=";
+    hash = "sha256-Bn4o6/fVaf7BfpZm9HIP4ApAu8s3fvNcIutGlsEtCKk=";
   };
 
   pythonRelaxDeps = true;
