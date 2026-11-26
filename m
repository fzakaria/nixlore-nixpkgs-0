From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystiebeleltron: 0.10.1 -> 0.11.0
Date: Thu, 26 Nov 2026 15:24:31 +0000
Message-ID: <593688.patch.231e01e23009@nixpkgs.nixlore.dev>
In-Reply-To: <593688@nixpkgs.nixlore.dev>
References: <593688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593688/commits/231e01e23009c0ccafc0503c9910eb03504667ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystiebeleltron/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystiebeleltron/default.nix b/pkgs/development/python-modules/pystiebeleltron/default.nix
index e2496989c791..798031b72e20 100644
--- a/pkgs/development/python-modules/pystiebeleltron/default.nix
+++ b/pkgs/development/python-modules/pystiebeleltron/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pystiebeleltron";
-  version = "0.10.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ThyMYthOS";
     repo = "python-stiebel-eltron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9g/ZM3h9ivySAYwDgbswwkIYXeG44IhOvgJyLnwdKps=";
+    hash = "sha256-42lfxunhQnoz24MqvU7wZZqwSqV6Dk6HHqaLJzGQy18=";
   };
 
   build-system = [ hatchling ];
