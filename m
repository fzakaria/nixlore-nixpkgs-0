From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chatlas: fix broken build
Date: Wed, 04 Mar 2026 20:28:47 +0000
Message-ID: <496684.patch.97645580c077@nixpkgs.nixlore.dev>
In-Reply-To: <496684@nixpkgs.nixlore.dev>
References: <496684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496684/commits/97645580c07758c3e78f627e16882319ef8b8d0b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chatlas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/chatlas/default.nix b/pkgs/development/python-modules/chatlas/default.nix
index be3153e0eed1..2fc4af668dda 100644
--- a/pkgs/development/python-modules/chatlas/default.nix
+++ b/pkgs/development/python-modules/chatlas/default.nix
@@ -24,6 +24,7 @@
   pillow,
   pytest-asyncio,
   pytest-snapshot,
+  pytest-vcr,
   pytestCheckHook,
   tenacity,
 }:
@@ -64,6 +65,7 @@ buildPythonPackage rec {
     pillow
     pytest-asyncio
     pytest-snapshot
+    pytest-vcr
     pytestCheckHook
     tenacity
   ];
