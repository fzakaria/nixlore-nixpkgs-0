From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/50] python3Packages.kotsu: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:00 +0000
Message-ID: <471221.patch.5f6e7c5d7d10@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/5f6e7c5d7d106a5bb012b87fcb4028c6a9210f4d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kotsu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kotsu/default.nix b/pkgs/development/python-modules/kotsu/default.nix
index 9d6e083a2cdf..6907a97a52ed 100644
--- a/pkgs/development/python-modules/kotsu/default.nix
+++ b/pkgs/development/python-modules/kotsu/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "datavaluepeople";
     repo = "kotsu";
     rev = "v${version}";
-    hash = "sha256-V5OkgiLUTRNbNt6m94+aYUZd9Nw+/60LfhrqqdFhiUw=";
+    hash = "sha256-dgAO/owdRjhlTcL9wlRI3z/BVK6avb2bu3/nruu2B4E=";
   };
 
   propagatedBuildInputs = [
