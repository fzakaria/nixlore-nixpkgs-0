From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: fix mcp dependency
Date: Thu, 29 Oct 2026 01:42:30 +0000
Message-ID: <580342.patch.1476175c7f66@nixpkgs.nixlore.dev>
In-Reply-To: <580342@nixpkgs.nixlore.dev>
References: <580342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580342/commits/1476175c7f661b20ab47d0fcfaa27de36e450ba1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index f8479f58d5e3..82aee43dccbb 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -136,7 +136,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       loguru
       lxml
       markdown
-      mcp
+      mcp_1
       msoffcrypto-tool
       nltk
       onnxruntime
