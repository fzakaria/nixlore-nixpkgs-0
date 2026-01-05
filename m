From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patatt: 0.6.3 -> 0.7.0
Date: Mon, 05 Jan 2026 07:26:42 +0000
Message-ID: <477060.patch.e233565495f2@nixpkgs.nixlore.dev>
In-Reply-To: <477060@nixpkgs.nixlore.dev>
References: <477060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477060/commits/e233565495f2bccac9ca84ace47381b587c97979
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patatt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/patatt/package.nix b/pkgs/by-name/pa/patatt/package.nix
index 9d132293825a..4ad4280d8f24 100644
--- a/pkgs/by-name/pa/patatt/package.nix
+++ b/pkgs/by-name/pa/patatt/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "patatt";
-  version = "0.6.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mAgm9lKdJXbCZ8ofVk1b7wRstH5UIVu1mO1sS5stCig=";
+    hash = "sha256-97K+ihXyUfu8kMa3NKuRBlSnqdGENpzp53ttJuQ7nuo=";
   };
 
   build-system = with python3Packages; [
