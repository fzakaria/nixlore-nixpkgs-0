From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tlslite-ng: 0.8.2 -> 0.9.0b2
Date: Sat, 04 Oct 2025 15:04:51 +0000
Message-ID: <448557.patch.7e4d45fe6c6c@nixpkgs.nixlore.dev>
In-Reply-To: <448557@nixpkgs.nixlore.dev>
References: <448557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448557/commits/7e4d45fe6c6c4f44936c6af89f459853e4cc0fe0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlslite-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tlslite-ng/default.nix b/pkgs/development/python-modules/tlslite-ng/default.nix
index de05af7f786c..914f49998b35 100644
--- a/pkgs/development/python-modules/tlslite-ng/default.nix
+++ b/pkgs/development/python-modules/tlslite-ng/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "tlslite-ng";
-  version = "0.8.2";
+  version = "0.9.0b2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tlsfuzzer";
     repo = "tlslite-ng";
     tag = "v${version}";
-    hash = "sha256-lKSFPJ4Dm8o1zUgvXjUUpStV5M+xf7s6wOg2ceYbpbw=";
+    hash = "sha256-Z0nVC6XcnA3I4H8s0KkKd5gkJ1kfWd4d/2/2eJyo7lQ=";
   };
 
   build-system = [ setuptools ];
