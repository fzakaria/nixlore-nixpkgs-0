From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] darwin.text_cmds: 190.0.1 -> 195
Date: Wed, 22 Oct 2025 00:37:46 +0000
Message-ID: <454402.patch.bc25178c69cf@nixpkgs.nixlore.dev>
In-Reply-To: <454402@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402/commits/bc25178c69cfa863e5b1f2bb1e66e9f405472f89
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/text_cmds/compare/text_cmds-190.0.1...text_cmds-195
---
 .../darwin/apple-source-releases/text_cmds/package.nix        | 2 +-
 pkgs/os-specific/darwin/apple-source-releases/versions.json   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
index b4b31530895d..6c71c21c1ee7 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
@@ -45,7 +45,7 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-dZ+yJyfflhmUyx3gitRXC115QxS87SGC4/HjMa199Ts=";
+  xcodeHash = "sha256-4nwDGUBSx5jjeLQ3EGQFdPZE2MfNGcBvlTU/Sye6OIk=";
 
   postPatch = ''
     # Improve compatiblity with libmd in nixpkgs.
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index b806b523c200..a80d604e2b83 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -108,8 +108,8 @@
     "version": "1026.140.2"
   },
   "text_cmds": {
-    "hash": "sha256-76dagwRcAf5fpoyH5FDR5kdCldv6Mgre6aFBzxaCRkg=",
-    "version": "190.0.1"
+    "hash": "sha256-5BBH/v1mJpExz65VDX6oh3dFCz49E+JMqJxkO96Y/xo=",
+    "version": "195"
   },
   "top": {
     "hash": "sha256-e+k/jE49BMZZ24ge9JCa2ct5f1og6ewWb6U5ZMWdIEc=",
