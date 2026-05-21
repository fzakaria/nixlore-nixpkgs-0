From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-cluster: 2.6.3-unstable-2026-03-26 -> 1.6.3-unstable-2026-03-26
Date: Thu, 21 May 2026 13:40:48 +0000
Message-ID: <522660.patch.39884accea94@nixpkgs.nixlore.dev>
In-Reply-To: <522660@nixpkgs.nixlore.dev>
References: <522660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522660/commits/39884accea949d6eb770074a7243b62942e191e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch-cluster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
index 8a8dd1e1d328..af9f049d5496 100644
--- a/pkgs/development/python-modules/torch-cluster/default.nix
+++ b/pkgs/development/python-modules/torch-cluster/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "torch-cluster";
-  version = "2.6.3-unstable-2026-03-26";
+  version = "1.6.3-unstable-2026-03-26";
   pyproject = true;
   __structuredAttrs = true;
 
