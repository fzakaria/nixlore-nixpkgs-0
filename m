From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varia: 2025.10.14-1 -> 2026.11.16
Date: Wed, 14 Jan 2026 11:23:42 +0000
Message-ID: <480013.patch.f35caed1feca@nixpkgs.nixlore.dev>
In-Reply-To: <480013@nixpkgs.nixlore.dev>
References: <480013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480013/commits/f35caed1fecad6d79b0e4e644ac514407babf099
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/varia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
index 582ed8c48934..0be719558c64 100644
--- a/pkgs/by-name/va/varia/package.nix
+++ b/pkgs/by-name/va/varia/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "varia";
-  version = "2025.10.14-1";
+  version = "2026.11.16";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "giantpinkrobots";
     repo = "varia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Spx9boNNeOXGr82uVKSpHCbimflKKjbjur+aKsNZFhY=";
+    hash = "sha256-FmOIP6+B6eaa8Eg1Ueh/2EjxRlzQZnwYL4bipRtj+PU=";
   };
 
   nativeBuildInputs = [
