From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python-packages: added new entries
Date: Mon, 04 May 2026 18:25:07 +0000
Message-ID: <516595.patch.be34f4f782c6@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/be34f4f782c64d086da9e8db8c4cfb02ded8c91c
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8350b4d38e44..908ac957d500 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2277,6 +2277,8 @@ self: super: with self; {
 
   braintree = callPackage ../development/python-modules/braintree { };
 
+  brainzutils = callPackage ../development/python-modules/brainzutils { };
+
   branca = callPackage ../development/python-modules/branca { };
 
   braq = callPackage ../development/python-modules/braq { };
@@ -3618,6 +3620,8 @@ self: super: with self; {
 
   dataset = callPackage ../development/python-modules/dataset { };
 
+  datasethoster = callPackage ../development/python-modules/datasethoster { };
+
   datasets = callPackage ../development/python-modules/datasets { };
 
   datasette = callPackage ../development/python-modules/datasette { };
@@ -5637,6 +5641,8 @@ self: super: with self; {
 
   flask-dance = callPackage ../development/python-modules/flask-dance { };
 
+  flask-debugtoolbar = callPackage ../development/python-modules/flask-debugtoolbar { };
+
   flask-dramatiq = callPackage ../development/python-modules/flask-dramatiq { };
 
   flask-elastic = callPackage ../development/python-modules/flask-elastic { };
@@ -5645,6 +5651,8 @@ self: super: with self; {
 
   flask-gravatar = callPackage ../development/python-modules/flask-gravatar { };
 
+  flask-htmx = callPackage ../development/python-modules/flask-htmx { };
+
   flask-httpauth = callPackage ../development/python-modules/flask-httpauth { };
 
   flask-jwt-extended = callPackage ../development/python-modules/flask-jwt-extended { };
@@ -9582,6 +9590,8 @@ self: super: with self; {
 
   mayim = callPackage ../development/python-modules/mayim { };
 
+  mbdata = callPackage ../development/python-modules/mbdata { };
+
   mbddns = callPackage ../development/python-modules/mbddns { };
 
   mbstrdecoder = callPackage ../development/python-modules/mbstrdecoder { };
