From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamlit-folium: 0.26.2 -> 0.27.1
Date: Sat, 28 Mar 2026 17:08:36 +0000
Message-ID: <504417.patch.fee4beb0ea7a@nixpkgs.nixlore.dev>
In-Reply-To: <504417@nixpkgs.nixlore.dev>
References: <504417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504417/commits/fee4beb0ea7af84f1c0cad2e2a3411f1a26b783c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/randyzwitch/streamlit-folium/compare/v0.26.2...v0.27.1

Changelog: https://github.com/randyzwitch/streamlit-folium/releases/tag/v0.27.1
---
 pkgs/development/python-modules/streamlit-folium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit-folium/default.nix b/pkgs/development/python-modules/streamlit-folium/default.nix
index 22be9642330d..9cd90f60b14a 100644
--- a/pkgs/development/python-modules/streamlit-folium/default.nix
+++ b/pkgs/development/python-modules/streamlit-folium/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "streamlit-folium";
-  version = "0.26.2";
+  version = "0.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randyzwitch";
     repo = "streamlit-folium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6BCJ1j6p46EA696Ll9p3JOwGywp5gdhFA6k6HhVAZYo=";
+    hash = "sha256-8FpU0dCuHlGvr2k8LAJs2tR3yRSIOHc+Q5V13oSNgEI=";
   };
 
   postPatch = ''
