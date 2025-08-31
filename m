From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.boost-histogram: add `pythonImportsCheck`
Date: Sun, 31 Aug 2025 09:16:04 +0000
Message-ID: <438836.patch.fff3dacf2dc2@nixpkgs.nixlore.dev>
In-Reply-To: <438836@nixpkgs.nixlore.dev>
References: <438836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438836/commits/fff3dacf2dc25bd91817550aef82a85aeb634ea0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boost-histogram/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
index d4550682f605..797e1732ce04 100644
--- a/pkgs/development/python-modules/boost-histogram/default.nix
+++ b/pkgs/development/python-modules/boost-histogram/default.nix
@@ -73,6 +73,8 @@ buildPythonPackage rec {
     "test_numpy_conversion_4"
   ];
 
+  pythonImportsCheck = [ "boost_histogram" ];
+
   meta = {
     description = "Python bindings for the C++14 Boost::Histogram library";
     homepage = "https://github.com/scikit-hep/boost-histogram";
