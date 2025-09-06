From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible: add note about pinned package
Date: Sat, 06 Sep 2025 10:35:19 +0000
Message-ID: <440639.patch.9829bdbd3425@nixpkgs.nixlore.dev>
In-Reply-To: <440639@nixpkgs.nixlore.dev>
References: <440639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440639/commits/9829bdbd3425f2100e0cd02884fd3edbc8d69eb7
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index db257a1a51db..4322c9f6a58c 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,6 +32,8 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
+  # IMPORTANT: When bumping the minor version (2.XX.0 - the XX), please update pinned package in pkgs/top-level/all-packages.nix
+  # There are pinned packages called ansible_2_XX, create a new one with the previous minor version and then update the version here
   version = "2.19.1";
   pyproject = true;
 
