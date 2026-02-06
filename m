From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.gradio-client: fix tests
Date: Fri, 06 Feb 2026 16:13:49 +0000
Message-ID: <487673.patch.4016f1755a9c@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/4016f1755a9c2a0410bd01254439a23f15df4f3d
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/client.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index d4c02beafb07..7c218fabfdae 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -23,6 +23,7 @@
   pydub,
   pytest-asyncio,
   pytestCheckHook,
+  requests,
   rich,
   safehttpx,
   tomlkit,
@@ -85,6 +86,7 @@ buildPythonPackage rec {
     pydub
     pytest-asyncio
     pytestCheckHook
+    requests
     rich
     safehttpx
     tomlkit
