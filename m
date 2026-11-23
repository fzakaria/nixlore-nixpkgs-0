From: "udf" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdris2: 0.9.1 -> 0.10.0
Date: Mon, 23 Nov 2026 21:53:33 +0000
Message-ID: <592290.patch.36d5c62fb6ff@nixpkgs.nixlore.dev>
In-Reply-To: <592290@nixpkgs.nixlore.dev>
References: <592290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592290/commits/36d5c62fb6ffe6850850315443c2e68ee10e5047
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdris2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
index e5df5fcea94f..8e51c9ad214b 100644
--- a/pkgs/by-name/mp/mpdris2/package.nix
+++ b/pkgs/by-name/mp/mpdris2/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mpDris2";
-  version = "0.9.1";
+  version = "0.10.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "eonpatapon";
     repo = "mpDris2";
     tag = finalAttrs.version;
-    hash = "sha256-1Y6K3z8afUXeKhZzeiaEF3yqU0Ef7qdAj9vAkRlD2p8=";
+    hash = "sha256-Caw7WZIpTgwaXJ/voKI6rsDigvyrHK3t/QM4B3WJlE0=";
   };
 
   preConfigure = ''
