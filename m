From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mitmproxy: unpin brotli
Date: Sun, 16 Nov 2025 15:15:38 +0000
Message-ID: <462265.patch.08b559f34f09@nixpkgs.nixlore.dev>
In-Reply-To: <462265@nixpkgs.nixlore.dev>
References: <462265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462265/commits/08b559f34f09070bba98d114c69f73de03e64daa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index f0ce75afc207..eacee3afb4b6 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "bcrypt"
+    "brotli"
     "cryptography"
     "flask"
     "h2"
