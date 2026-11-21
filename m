From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.13.3 -> 0.13.4
Date: Sat, 21 Nov 2026 21:57:40 +0000
Message-ID: <591493.patch.331be97c808f@nixpkgs.nixlore.dev>
In-Reply-To: <591493@nixpkgs.nixlore.dev>
References: <591493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591493/commits/331be97c808f3059ab66a523e08531d261aec60d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 6f6d9e8a13e3..1e9d19a9b6a1 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.13.3";
+  version = "0.13.4";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-cyMlCVgUd+zNsrmkL833lVjwfhF50IQsNjC1cWwu8bs=";
+    hash = "sha256-WIIkor+oU9Lr68AzBlmvdsTPbij+tW9ObXd81dGmIvo=";
   };
 
   # we need datasets_3 for SpeechT5 embeddings
@@ -35,7 +35,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-uYXXyi6qN2269PLMQg6POqREdM1UCJc4cEzyGp6LkAQ=";
+    npmDepsHash = "sha256-uw1FSeJxfCrqvxM6cPJcKOSOWG9g0VfaUUfGOVXIWco=";
 
     npmFlags = [ "--force" ];
 
