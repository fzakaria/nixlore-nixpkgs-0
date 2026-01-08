From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] haskellPackages.cabal-pkg-config-version-hook: 0.1.0.1 -> 0.1.1.0
Date: Thu, 08 Jan 2026 15:57:26 +0000
Message-ID: <478114.patch.b19910075c07@nixpkgs.nixlore.dev>
In-Reply-To: <478114@nixpkgs.nixlore.dev>
References: <478114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478114/commits/b19910075c0798c1e3d7890441eab27981866a36
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cabal-pkg-config-version-hook.nix         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix b/pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix
new file mode 100644
index 000000000000..0381063b1689
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix
@@ -0,0 +1,24 @@
+{
+  mkDerivation,
+  base,
+  Cabal,
+  containers,
+  lens,
+  lib,
+  process,
+}:
+mkDerivation {
+  pname = "cabal-pkg-config-version-hook";
+  version = "0.1.1.0";
+  sha256 = "18l87dcq2854vqchg21bvv85sdm4126nbk8sj9ilr5819qslk26f";
+  libraryHaskellDepends = [
+    base
+    Cabal
+    containers
+    lens
+    process
+  ];
+  homepage = "https://github.com/hercules-ci/hercules-ci-agent/tree/master/cabal-pkg-config-version-hook#readme";
+  description = "Make Cabal aware of pkg-config package versions";
+  license = lib.licensesSpdx."BSD-3-Clause";
+}
