From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.incomfort-client: 0.6.10 -> 0.6.11
Date: Thu, 08 Jan 2026 21:09:42 +0000
Message-ID: <478200.patch.8c4e627abdbb@nixpkgs.nixlore.dev>
In-Reply-To: <478200@nixpkgs.nixlore.dev>
References: <478200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478200/commits/8c4e627abdbb25fa9e301bd00adc8a55defad09f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/incomfort-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index a1ac630b6e40..138cf9286f28 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "incomfort-client";
-  version = "0.6.10";
+  version = "0.6.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "incomfort-client";
     tag = "v${version}";
-    hash = "sha256-+RSKmWVNLiI/NzfbM/xu+/sCNYvkZ2l/AE5TwnF4RCc=";
+    hash = "sha256-HCawa+eFpC0t/dC8fQ+teMaPpuxrYBprEV8SxnhZ1ls=";
   };
 
   build-system = [ poetry-core ];
