From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.chromadb: add `rich` dependency
Date: Thu, 29 Oct 2026 13:32:46 +0000
Message-ID: <580508.patch.fa1c99987423@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508/commits/fa1c999874238d9194c451f21bc70ac9eb6dd968
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as listed upstream
---
 pkgs/development/python-modules/chromadb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 62d01a5cbbae..d829ca2056cb 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -34,6 +34,7 @@
   pydantic-settings,
   pypika,
   pyyaml,
+  rich,
   tenacity,
   tokenizers,
   tqdm,
@@ -148,6 +149,7 @@ buildPythonPackage (finalAttrs: {
     pydantic-settings
     pypika
     pyyaml
+    rich
     tenacity
     tokenizers
     tqdm
