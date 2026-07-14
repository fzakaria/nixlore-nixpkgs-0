From: "ryan" <ryanmoodie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.logbook: add typing-extensions dependency
Date: Tue, 14 Jul 2026 17:19:02 +0000
Message-ID: <541884.patch.0815af1e66c0@nixpkgs.nixlore.dev>
In-Reply-To: <541884@nixpkgs.nixlore.dev>
References: <541884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541884/commits/0815af1e66c0b9b9f94fdf5c95f271f47c8e90c3
X-GitHub-Login: eidoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logbook/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index 1eced7911e03..6d1d05d08829 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -15,6 +15,7 @@
   setuptools,
   setuptools-rust,
   sqlalchemy,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,6 +35,10 @@ buildPythonPackage (finalAttrs: {
     setuptools-rust
   ];
 
+  propagatedBuildInputs = [
+    typing-extensions
+  ];
+
   nativeBuildInputs = [
     cargo
     rustc
