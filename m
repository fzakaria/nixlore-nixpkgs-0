From: "Paul Fauchon" <paul@logit.global>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planify: 4.21.0 -> 4.21.1
Date: Tue, 01 Dec 2026 11:17:50 +0000
Message-ID: <596064.patch.bf14cb7c4e8b@nixpkgs.nixlore.dev>
In-Reply-To: <596064@nixpkgs.nixlore.dev>
References: <596064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596064/commits/bf14cb7c4e8b1f24b6235fb35aebe962e4424947
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 70ed59e124db..7f19dee280b2 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "planify";
-  version = "4.21.0";
+  version = "4.21.1";
 
   src = fetchFromGitHub {
     owner = "alainm23";
     repo = "planify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lhlm6p3c5Gi20aHMWAZ0oOJDlJzGH8pI454cDRwIWIg=";
+    hash = "sha256-IxiPk2hqOK0v7/heXRe/DdlRxZFjsPckQyj0+Z590MI=";
     fetchSubmodules = true;
   };
 
