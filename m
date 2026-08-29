From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] seagoat: fix build by relaxing deepmerge
Date: Sat, 29 Aug 2026 06:16:09 +0000
Message-ID: <557615.patch.fc9d186318da@nixpkgs.nixlore.dev>
In-Reply-To: <557615@nixpkgs.nixlore.dev>
References: <557615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557615/commits/fc9d186318da4ceeaac130a00a2f85b1c7c63ac5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seagoat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
index facee73445a8..0b64bd03d2f6 100644
--- a/pkgs/by-name/se/seagoat/package.nix
+++ b/pkgs/by-name/se/seagoat/package.nix
@@ -30,6 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "chardet"
     "chromadb"
+    "deepmerge"
     "ollama"
     "psutil"
     "setuptools"
