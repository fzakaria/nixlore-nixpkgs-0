From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-interpreter: unbreak, relax build dep
Date: Wed, 03 Sep 2025 14:53:01 +0000
Message-ID: <439882.patch.79f06a516cc5@nixpkgs.nixlore.dev>
In-Reply-To: <439882@nixpkgs.nixlore.dev>
References: <439882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439882/commits/79f06a516cc52990ecdd93cca673fcd775a74cf4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/open-interpreter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
index c6b93896adb1..6ba57d82594f 100644
--- a/pkgs/development/python-modules/open-interpreter/default.nix
+++ b/pkgs/development/python-modules/open-interpreter/default.nix
@@ -57,6 +57,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "anthropic"
     "google-generativeai"
+    "html2text"
     "psutil"
     "rich"
     "starlette"
