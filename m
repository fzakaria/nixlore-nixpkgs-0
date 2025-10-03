From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-chroma: 0.2.6 -> 1.0.0a1
Date: Fri, 03 Oct 2025 06:05:39 +0000
Message-ID: <448150.patch.94bdf54b61c6@nixpkgs.nixlore.dev>
In-Reply-To: <448150@nixpkgs.nixlore.dev>
References: <448150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448150/commits/94bdf54b61c6679f53970d473ed5bf489267dcd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-chroma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index e412b4e02738..2a57bf6d1100 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-chroma";
-  version = "0.2.6";
+  version = "1.0.0a1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-chroma==${version}";
-    hash = "sha256-HxoxxOgiDC/rf4hCA6uQBPmK11/fqddc5d4nMpIFxEw=";
+    hash = "sha256-VudoBxELs9DCGRREwTs0q/m7HGzC1nokPSa8GSE0H+c=";
   };
 
   sourceRoot = "${src.name}/libs/partners/chroma";
