From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conpass: 0.3.0 -> 0.3.1
Date: Sat, 21 Nov 2026 08:47:13 +0000
Message-ID: <591211.patch.1424d6b6adaf@nixpkgs.nixlore.dev>
In-Reply-To: <591211@nixpkgs.nixlore.dev>
References: <591211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591211/commits/1424d6b6adafa2b93e8e036ce40e03f5083b20a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conpass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conpass/package.nix b/pkgs/by-name/co/conpass/package.nix
index 29fc21563077..8c33e6b0146d 100644
--- a/pkgs/by-name/co/conpass/package.nix
+++ b/pkgs/by-name/co/conpass/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "conpass";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "login-securite";
     repo = "conpass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EXmmLL2z/jG3ThIyOXnJbYoorOg40HRhJ/74hN44NO4=";
+    hash = "sha256-DFEB38oMvguYe3BNPidSl+HmZ3jZ1oy0XnwOqoNOd/Y=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
