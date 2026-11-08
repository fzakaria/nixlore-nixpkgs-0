From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/59] python3Packages.nvidia-matmul-heuristics: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:46 +0000
Message-ID: <584769.patch.de2f63ae3131@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/de2f63ae31313490fb70ee1325ca2b29ee93cd1a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvidia-matmul-heuristics/default.nix          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix b/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
index 96633856c270..f5e024bd50ca 100644
--- a/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
+++ b/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
@@ -45,7 +45,6 @@ buildPythonPackage {
   pname = "nvidia-matmul-heuristics";
   inherit version;
   format = "wheel";
-  __structuredAttrs = true;
 
   src =
     srcs.${stdenv.hostPlatform.system}
