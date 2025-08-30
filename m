From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] open-webui: fix build
Date: Sat, 30 Aug 2025 08:41:38 +0000
Message-ID: <438551.patch.898a1df73241@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551/commits/898a1df732414f7d293a207459c8e47679b33364
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 5b7407472592..0ac600275fd2 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -192,7 +192,7 @@ python3Packages.buildPythonApplication rec {
       pyxlsb
       qdrant-client
       rank-bm25
-      rapidocr
+      rapidocr-onnxruntime
       redis
       requests
       restrictedpython
