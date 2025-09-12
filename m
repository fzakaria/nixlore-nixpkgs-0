From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pychess: add standard-telnetlib
Date: Fri, 12 Sep 2025 19:41:06 +0000
Message-ID: <442459.patch.d1107527d8fe@nixpkgs.nixlore.dev>
In-Reply-To: <442459@nixpkgs.nixlore.dev>
References: <442459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442459/commits/d1107527d8fe88c1f937eec76295fc48e14fc8cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pychess/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index ea52b105a179..3b7cd8afd4fd 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication rec {
     sqlalchemy
     pexpect
     psutil
+    standard-telnetlib
     websockets
     ptyprocess
   ];
