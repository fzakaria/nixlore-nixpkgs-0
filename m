From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeekscript: 1.3.2-unstable-2025-11-10 -> 1.3.2-unstable-2025-12-08
Date: Sat, 29 Nov 2025 07:19:57 +0000
Message-ID: <466179.patch.8042f12447fa@nixpkgs.nixlore.dev>
In-Reply-To: <466179@nixpkgs.nixlore.dev>
References: <466179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466179/commits/8042f12447fade0fdb416cea0fddbc1a6eb48bb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekscript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 26bc495ece64..ae1b62e85285 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.2-unstable-2025-11-10";
+  version = "1.3.2-unstable-2025-12-08";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
-    rev = "7f3d41b495cc87ee0db5cc90ccd0f5c9a23487df";
-    hash = "sha256-IpoDSLPDF2p/Yuijb3xtvs1zivtYrKny/pY5dRL56QA=";
+    rev = "3c29e0cd6f948faa4fd398ad4ae31a25b6905748";
+    hash = "sha256-Vjmg+u6oJFhFuaSZ/5Dhj4oy1t0MNA2VuYOxQY0oENw=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
