From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy-protobuf_3_6: disable auto-update
Date: Thu, 12 Mar 2026 22:43:13 +0000
Message-ID: <499391.patch.ff6aba2d6cc7@nixpkgs.nixlore.dev>
In-Reply-To: <499391@nixpkgs.nixlore.dev>
References: <499391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499391/commits/ff6aba2d6cc7ab876c26fbfba2c9f3067f3ccc1c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-protobuf_3_6/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix b/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix
index d51ab7a1a898..221f22aa988b 100644
--- a/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix
+++ b/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix
@@ -13,6 +13,8 @@
 buildPythonPackage (finalAttrs: {
   pname = "mypy-protobuf";
   version = "3.6.0";
+  # nixpkgs-update: no auto update
+  # this is a pinned version
   pyproject = true;
 
   src = fetchFromGitHub {
