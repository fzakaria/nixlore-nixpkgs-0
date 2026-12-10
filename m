From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: relax gitpython to fix build
Date: Thu, 10 Dec 2026 23:00:55 +0000
Message-ID: <600542.patch.ebd5b1ab36e9@nixpkgs.nixlore.dev>
In-Reply-To: <600542@nixpkgs.nixlore.dev>
References: <600542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600542/commits/ebd5b1ab36e97f7d7e1859dc0cc9c2830c3b2182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 94c00cd40cfa..6702ae8fec43 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "argcomplete"
     "cryptography"
     "docker"
+    "gitpython"
     "pydantic"
     "requests"
     "rich"
