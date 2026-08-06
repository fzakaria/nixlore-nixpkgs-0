From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.typing-inspect: migrate to pyproject
Date: Thu, 06 Aug 2026 14:47:36 +0000
Message-ID: <549897.patch.0d2836187f52@nixpkgs.nixlore.dev>
In-Reply-To: <549897@nixpkgs.nixlore.dev>
References: <549897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549897/commits/0d2836187f524909d16a15e33e9caad6e9f59a99
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typing-inspect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typing-inspect/default.nix b/pkgs/development/python-modules/typing-inspect/default.nix
index 16c8e8cba07e..bda0308c6b35 100644
--- a/pkgs/development/python-modules/typing-inspect/default.nix
+++ b/pkgs/development/python-modules/typing-inspect/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage {
   pname = "typing-inspect";
   version = "0.9.0-unstable-2025-10-20";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ilevkivskyi";
