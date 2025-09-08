From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speedcrunch: unstable-2021-10-09 -> 0.12-unstable-2024-12-02
Date: Mon, 08 Sep 2025 03:35:33 +0000
Message-ID: <441107.patch.280635f07c96@nixpkgs.nixlore.dev>
In-Reply-To: <441107@nixpkgs.nixlore.dev>
References: <441107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441107/commits/280635f07c968e5ee58cdbf205cc1741c468b5fb
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream:
https://bitbucket.org/heldercorreia/speedcrunch/commits/branch/master

- Update the version of Speedcrunch to the penultimate latest upstream
  commit. The actual latest upstream commit enforces the use of Qt6, and
  the build fails if Qt6 is used.
---
 pkgs/by-name/sp/speedcrunch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/speedcrunch/package.nix b/pkgs/by-name/sp/speedcrunch/package.nix
index 4f3b79eb1982..5bfe19feb52a 100644
--- a/pkgs/by-name/sp/speedcrunch/package.nix
+++ b/pkgs/by-name/sp/speedcrunch/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "speedcrunch";
-  version = "unstable-2021-10-09";
+  version = "0.12-unstable-2024-12-02";
 
   src = fetchFromBitbucket {
     owner = "heldercorreia";
     repo = "speedcrunch";
-    rev = "74756f3438149c01e9edc3259b0f411fa319a22f";
-    sha256 = "sha256-XxQv+A5SfYXFIRK7yacxGHHne1Q93pwCGeHhchIKizU=";
+    rev = "db51fc5e547aa83834761d874d3518c06d0fec9e";
+    hash = "sha256-rnl4z/HU3lAF9Y1JvdM8LZWIV1NGfR4q5gOMxlNU2EA=";
   };
 
   sourceRoot = "source/src";
