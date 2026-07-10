From: "BENDI" <dev@bendipowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagstamon: Add missing dependencies
Date: Fri, 10 Jul 2026 12:33:46 +0000
Message-ID: <540317.patch.8bd903e4cd6d@nixpkgs.nixlore.dev>
In-Reply-To: <540317@nixpkgs.nixlore.dev>
References: <540317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540317/commits/8bd903e4cd6d44fb3ceca4fe0a6cfa400d2011ac
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the python deps

- packaging
- pyqt6-webengine

without which the application no longer launches.
---
 pkgs/by-name/na/nagstamon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
index 64b3a880920c..d7cf37dfea78 100644
--- a/pkgs/by-name/na/nagstamon/package.nix
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -41,8 +41,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     dbus-python
     keyring
     lxml
+    packaging
     psutil
     pyqt6
+    pyqt6-webengine
     pysocks
     python-dateutil
     requests
