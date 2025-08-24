From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpstat: 1.3.1 -> 1.3.2
Date: Sun, 24 Aug 2025 21:39:59 +0000
Message-ID: <436584.patch.08b06a2364c2@nixpkgs.nixlore.dev>
In-Reply-To: <436584@nixpkgs.nixlore.dev>
References: <436584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436584/commits/08b06a2364c25985036e35c5b6f12e67d77b8eea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httpstat/package.nix b/pkgs/by-name/ht/httpstat/package.nix
index 399bd3e3c91c..826e2b874db8 100644
--- a/pkgs/by-name/ht/httpstat/package.nix
+++ b/pkgs/by-name/ht/httpstat/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "httpstat";
-  version = "1.3.1";
+  version = "1.3.2";
   format = "pyproject";
   src = fetchFromGitHub {
     owner = "reorx";
     repo = "httpstat";
     rev = version;
-    sha256 = "sha256-zUdis41sQpJ1E3LdNwaCVj6gexi/Rk21IBUgoFISiDM=";
+    sha256 = "sha256-dOHFLw8suvpuZkcKEzq5HktMYBGE7+vtTD609TkAFfw=";
   };
 
   build-system = with python3Packages; [ setuptools ];
