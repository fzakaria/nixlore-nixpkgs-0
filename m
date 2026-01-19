From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hy: 1.1.0 -> 1.2.0
Date: Mon, 19 Jan 2026 03:55:55 +0000
Message-ID: <481519.patch.dbf9ddfbbd72@nixpkgs.nixlore.dev>
In-Reply-To: <481519@nixpkgs.nixlore.dev>
References: <481519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481519/commits/dbf9ddfbbd7292b5d84de93470aa6eb3c25918c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hy/default.nix b/pkgs/development/python-modules/hy/default.nix
index 368f4b550f58..5e994c93ca33 100644
--- a/pkgs/development/python-modules/hy/default.nix
+++ b/pkgs/development/python-modules/hy/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "hy";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hylang";
     repo = "hy";
     tag = version;
-    hash = "sha256-zaTe9sRmW+lzpbNVrnj5ccp1xIbN10FD1Jst/hM78Lw=";
+    hash = "sha256-uKkTH5vywJ5OrbbHIpHGLbTA/Px0/02JEXI8NIUvt/w=";
   };
 
   # https://github.com/hylang/hy/blob/1.0a4/get_version.py#L9-L10
