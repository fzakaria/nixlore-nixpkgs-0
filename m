From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/59] python3Packages.nvidia-modelopt: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:47 +0000
Message-ID: <584769.patch.3efbd1bbb8e3@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/3efbd1bbb8e323fcf8c4ff08eef8ca9afb0eebca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvidia-modelopt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvidia-modelopt/default.nix b/pkgs/development/python-modules/nvidia-modelopt/default.nix
index 2294a740972e..d05f4e049d82 100644
--- a/pkgs/development/python-modules/nvidia-modelopt/default.nix
+++ b/pkgs/development/python-modules/nvidia-modelopt/default.nix
@@ -70,7 +70,6 @@ buildPythonPackage (finalAttrs: {
   pname = "nvidia-modelopt";
   version = "0.48.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
