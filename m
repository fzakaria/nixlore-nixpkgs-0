From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miriway: 26.08 -> 26.08.1
Date: Mon, 31 Aug 2026 07:02:03 +0000
Message-ID: <558268.patch.8fed1bb184f3@nixpkgs.nixlore.dev>
In-Reply-To: <558268@nixpkgs.nixlore.dev>
References: <558268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558268/commits/8fed1bb184f3aece6953fe2ba91ab7dabab19d96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miriway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index ee4c2121bc3e..08f96817b18e 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miriway";
-  version = "26.08";
+  version = "26.08.1";
 
   src = fetchFromGitHub {
     owner = "Miriway";
     repo = "Miriway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2xQO49WU19NlAg+FYPDw3oKjY+GsTIbXNge/dYWxiTk=";
+    hash = "sha256-VnZuiTSeq/3TwHhoxcYSd36I/KI3MrGdKE1Gz4nmbjU=";
   };
 
   postPatch = ''
