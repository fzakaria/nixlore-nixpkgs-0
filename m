From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchtitan: enable __structuredAttrs
Date: Mon, 06 Jul 2026 15:26:51 +0000
Message-ID: <538987.patch.a386bfeb1819@nixpkgs.nixlore.dev>
In-Reply-To: <538987@nixpkgs.nixlore.dev>
References: <538987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538987/commits/a386bfeb1819c505891fbdbc32e6d8e4aac06ed9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchtitan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index da624b457808..3bf24a97c2bd 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   pname = "torchtitan";
   version = "0.2.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
