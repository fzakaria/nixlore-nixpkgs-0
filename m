From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-readers-file: fix build
Date: Sat, 07 Nov 2026 20:26:06 +0000
Message-ID: <584674.patch.9124b626e876@nixpkgs.nixlore.dev>
In-Reply-To: <584674@nixpkgs.nixlore.dev>
References: <584674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584674/commits/9124b626e8760367ec840b1e7f6c80dcfcf9b116
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-file/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/llama-index-readers-file/default.nix b/pkgs/development/python-modules/llama-index-readers-file/default.nix
index e85ee204fa90..b7e3b83e7603 100644
--- a/pkgs/development/python-modules/llama-index-readers-file/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-file/default.nix
@@ -6,6 +6,7 @@
   fetchPypi,
   hatchling,
   llama-index-core,
+  pandas,
   pymupdf,
   pypdf,
   striprtf,
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
     beautifulsoup4
     defusedxml
     llama-index-core
+    pandas
     pymupdf
     pypdf
     striprtf
