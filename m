From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamlit-folium: 0.27.4 -> 0.28.1
Date: Mon, 30 Nov 2026 16:28:11 +0000
Message-ID: <595654.patch.fde2b844ebcd@nixpkgs.nixlore.dev>
In-Reply-To: <595654@nixpkgs.nixlore.dev>
References: <595654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595654/commits/fde2b844ebcd45ff8308508bc30e47de1dae17c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit-folium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit-folium/default.nix b/pkgs/development/python-modules/streamlit-folium/default.nix
index 2faff3e74b20..ae4effdbcabb 100644
--- a/pkgs/development/python-modules/streamlit-folium/default.nix
+++ b/pkgs/development/python-modules/streamlit-folium/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "streamlit-folium";
-  version = "0.27.4";
+  version = "0.28.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randyzwitch";
     repo = "streamlit-folium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DpkAwbSi8nQ2E9ItxCq89ubPGn5u8/caYj0GaGuTnR4=";
+    hash = "sha256-1FJFGmwlcxl2/4dWlRY4dhZ9aUzqo8MJ9q4LkgtgoQA=";
   };
 
   postPatch = ''
