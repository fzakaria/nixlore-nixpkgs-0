From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vdirsyncer: relax aiostream
Date: Fri, 30 Oct 2026 11:35:05 +0000
Message-ID: <580943.patch.31ce76b09448@nixpkgs.nixlore.dev>
In-Reply-To: <580943@nixpkgs.nixlore.dev>
References: <580943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580943/commits/31ce76b09448b5ef526aa1ea21016e79e48acc64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vdirsyncer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 5615c50bf653..c22844a23aca 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-tqwEC4gNpnWPZcF6NpVy9i5zI76NIc0zDCb6E00bE3M=";
   };
 
+  pythonRelaxDeps = [ "aiostream" ];
+
   build-system = [
     setuptools
     setuptools-scm
