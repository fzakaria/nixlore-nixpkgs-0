From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vcver: 0.2.12 -> 0.2.0
Date: Sun, 24 Aug 2025 18:43:18 +0000
Message-ID: <436545.patch.b6518d7a2a19@nixpkgs.nixlore.dev>
In-Reply-To: <436545@nixpkgs.nixlore.dev>
References: <436545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436545/commits/b6518d7a2a1974c2fb7b5b714c15d4a310aa5c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vcver/default.nix b/pkgs/development/python-modules/vcver/default.nix
index d1f5d20566f4..b28b1bf6cca5 100644
--- a/pkgs/development/python-modules/vcver/default.nix
+++ b/pkgs/development/python-modules/vcver/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "vcver";
-  version = "0.2.12";
+  version = "0.2.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
