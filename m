From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutmut: 3.8.0 -> 3.8.1
Date: Mon, 02 Nov 2026 09:47:00 +0000
Message-ID: <582163.patch.dd0f7f160112@nixpkgs.nixlore.dev>
In-Reply-To: <582163@nixpkgs.nixlore.dev>
References: <582163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582163/commits/dd0f7f160112c338b5a7c4a3b97d4148da6968c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutmut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index e3380ba03397..c83488caf9bc 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mutmut";
-  version = "3.8.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "mutmut";
     owner = "boxed";
     tag = finalAttrs.version;
-    hash = "sha256-uPNPnGbCwPIlKjdvNUbClhkdKVoi2gSNBoP4xcb1AeI=";
+    hash = "sha256-M5OJ+b/+Ra8WEHLBgKMiINbTkRSuyjVGZqex2/alxcw=";
   };
 
   postPatch = ''
