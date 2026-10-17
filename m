From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/49] python3Packages.ttnn: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:50 +0000
Message-ID: <575230.patch.fd0993f355c7@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/fd0993f355c7d344e226e076364d7c4bf4ec8b76
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttnn/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
index e77ee5ac4493..d43236389887 100644
--- a/pkgs/development/python-modules/ttnn/default.nix
+++ b/pkgs/development/python-modules/ttnn/default.nix
@@ -25,7 +25,6 @@ buildPythonPackage {
   pname = "ttnn";
   inherit (tt-metal') version src;
   pyproject = true;
-  __structuredAttrs = true;
 
   # nanobind builds _ttnn.so against the stable ABI targeting python 3.12+
   disabled = pythonOlder "3.12";
