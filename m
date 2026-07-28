From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: 4.0.9.1 -> 4.0.9
Date: Tue, 28 Jul 2026 20:03:07 +0000
Message-ID: <546808.patch.80eecf05f25a@nixpkgs.nixlore.dev>
In-Reply-To: <546808@nixpkgs.nixlore.dev>
References: <546808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546808/commits/80eecf05f25ab37088a73a781ec137fcae94ec5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 933f89abaa69..3f1ce0f0d0eb 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -18,11 +18,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cider-2";
-  version = "4.0.9.1";
+  version = "4.0.9";
 
   src = fetchurl {
     url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-x64.deb";
-    hash = "sha256-MsA6lK3PsyOEx938FgJFx8l9oqwoM3FzIK5goF73lTs=";
+    hash = "sha256-JyWEqlG+fLlMu2Bph1571DO50LQyXb1wfTOVio8Jc1U=";
   };
 
   nativeBuildInputs = [
