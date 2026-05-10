From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.nanoeigenpy: fix nanobind cmake detection
Date: Sun, 10 May 2026 00:22:05 +0000
Message-ID: <518530.patch.226fd792407f@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/226fd792407f59b60138ed102e150534b0bc8ab6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanoeigenpy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/nanoeigenpy/default.nix b/pkgs/development/python-modules/nanoeigenpy/default.nix
index f5e4424dc825..22e0d1dc3ab6 100644
--- a/pkgs/development/python-modules/nanoeigenpy/default.nix
+++ b/pkgs/development/python-modules/nanoeigenpy/default.nix
@@ -8,6 +8,8 @@
   # nativeBuildInputs
   cmake,
   doxygen,
+
+  # buildInputs
   nanobind,
 
   # propagatedBuildInputs
@@ -65,6 +67,9 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cmake
     doxygen
+  ];
+
+  buildInputs = [
     nanobind
   ];
 
