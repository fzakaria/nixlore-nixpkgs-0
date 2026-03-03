From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeekscript: 1.3.2-61 -> 1.3.2-75
Date: Tue, 03 Mar 2026 19:59:22 +0000
Message-ID: <496317.patch.fa0850f6be88@nixpkgs.nixlore.dev>
In-Reply-To: <496317@nixpkgs.nixlore.dev>
References: <496317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496317/commits/fa0850f6be8801863249f060e17e2834aca06c81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekscript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 92f8bf43094b..e981c76da634 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.2-61";
+  version = "1.3.2-75";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
-    rev = "7f3d41b495cc87ee0db5cc90ccd0f5c9a23487df";
-    hash = "sha256-IpoDSLPDF2p/Yuijb3xtvs1zivtYrKny/pY5dRL56QA=";
+    rev = "74591d35d6e9fbb805d2af738032c05b31d3c93a";
+    hash = "sha256-VAcbrzRIKdPC3q7U+ze7d3lVwDessHVL9orNYKzLovs=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
