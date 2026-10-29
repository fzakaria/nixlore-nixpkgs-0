From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.chromadb: remove unused dependencies
Date: Thu, 29 Oct 2026 13:32:44 +0000
Message-ID: <580508.patch.e4c375fc9cd8@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508/commits/e4c375fc9cd806e9d9d56a02e16b20b3e3fb967f
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requests is not listed as dependency upstream
posthog got removed with https://github.com/chroma-core/chroma/pull/6489
---
 pkgs/development/python-modules/chromadb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index cee16f554e1b..db6dd68e2068 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -36,7 +36,6 @@
   pydantic-settings,
   pypika,
   pyyaml,
-  requests,
   tenacity,
   tokenizers,
   tqdm,
@@ -155,7 +154,6 @@ buildPythonPackage (finalAttrs: {
     pydantic-settings
     pypika
     pyyaml
-    requests
     tenacity
     tokenizers
     tqdm
