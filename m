From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python2-packages: cleanup disabled attrs
Date: Sun, 03 May 2026 21:30:24 +0000
Message-ID: <516241.patch.5366dabecfaa@nixpkgs.nixlore.dev>
In-Reply-To: <516241@nixpkgs.nixlore.dev>
References: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241/commits/5366dabecfaa57d131900918b79435f226fae038
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 54 -----------------------------
 1 file changed, 54 deletions(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 8784cb32b65a..36b6823a2d73 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -7,65 +7,11 @@ self: super:
 with self;
 with super;
 {
-  attrs = disabled super.attrs;
-
   bootstrapped-pip = toPythonModule (callPackage ../development/python2-modules/bootstrapped-pip { });
 
-  cffi = disabled super.cffi;
-
-  configparser = disabled super.configparser;
-
-  contextlib2 = disabled super.contextlib2;
-
-  coverage = disabled super.coverage;
-
-  filelock = disabled super.filelock;
-
-  hypothesis = disabled super.hypothesis;
-
-  importlib-metadata = disabled super.importlib-metadata;
-
-  jinja2 = disabled super.jinja2;
-
-  markupsafe = disabled super.markupsafe;
-
-  mock = disabled super.mock;
-
-  more-itertools = disabled super.more-itertools;
-
-  ninja = disabled super.ninja;
-
-  packaging = disabled super.packaging;
-
   pip = callPackage ../development/python2-modules/pip { };
 
-  pluggy = disabled super.pluggy;
-
-  pycairo = disabled super.pycairo;
-
-  pyparsing = disabled super.pyparsing;
-
-  pytest = disabled super.pytest;
-
-  pytest_4 = disabled super.pytest;
-
-  pytest-xdist = disabled super.pytest-xdist;
-
-  recoll = disabled super.recoll;
-
-  rivet = disabled super.rivet;
-
-  rpm = disabled super.rpm;
-
   setuptools = callPackage ../development/python2-modules/setuptools { };
 
-  six = disabled super.six;
-
-  wcwidth = disabled super.wcwidth;
-
   wheel = callPackage ../development/python2-modules/wheel { };
-
-  zeek = disabled super.zeek;
-
-  zipp = disabled super.zipp;
 }
