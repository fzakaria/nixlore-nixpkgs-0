From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frei0r: 3.2.3 -> 3.5.0
Date: Tue, 25 Aug 2026 07:33:15 +0000
Message-ID: <556332.patch.3e9e4ace03ea@nixpkgs.nixlore.dev>
In-Reply-To: <556332@nixpkgs.nixlore.dev>
References: <556332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556332/commits/3e9e4ace03ead3083da4ae78f5de573d5cb08707
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frei0r/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frei0r/package.nix b/pkgs/by-name/fr/frei0r/package.nix
index 3ffc9bfd86a3..23f077b8c8b6 100644
--- a/pkgs/by-name/fr/frei0r/package.nix
+++ b/pkgs/by-name/fr/frei0r/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frei0r-plugins";
-  version = "3.2.3";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "frei0r";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DcimKzQHlS9qXxaRHQ5wIGFtnEijHQjtm6pTBEW0OPk=";
+    hash = "sha256-M1qdv4DVYDhvcXIWsgevMGR7f2P4KvyaK8FYpm50Juk=";
   };
 
   strictDeps = true;
