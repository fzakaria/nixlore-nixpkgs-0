From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.12.0 -> 0.12.2
Date: Thu, 15 Oct 2026 00:57:06 +0000
Message-ID: <574211.patch.8da97c363f4f@nixpkgs.nixlore.dev>
In-Reply-To: <574211@nixpkgs.nixlore.dev>
References: <574211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574211/commits/8da97c363f4ff98d9c1f5bd8c514bd9302df339a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.12.0...v0.12.2
Changelog: https://github.com/open-webui/open-webui/blob/v0.12.1/CHANGELOG.md
Changelog: https://github.com/open-webui/open-webui/blob/v0.12.2/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 96cc08615278..46a1e0dff7aa 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.12.0";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-x8Mxy7KHGqC1qmOp6/UsO7ntq07l1jrKTaR9XiOK2d0=";
+    hash = "sha256-e7A2wcOoRQAKKZiXr/mGcgicjWHlkUuhkvsGw70CuIo=";
   };
 
   # we need datasets_3 for SpeechT5 embeddings
@@ -35,7 +35,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-FD433gQae9Ip5awPau83UqCezbsnyUbOgpnSka+nFng=";
+    npmDepsHash = "sha256-4rZUxkp/VMc3sp5fittjs5BxdJ4qGTqfVjeABxuHrgw=";
 
     npmFlags = [ "--force" ];
 
