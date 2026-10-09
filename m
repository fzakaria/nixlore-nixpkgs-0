From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: 2.0.1 -> 2.1.0
Date: Fri, 09 Oct 2026 19:06:45 +0000
Message-ID: <572218.patch.c4cf1c0400ee@nixpkgs.nixlore.dev>
In-Reply-To: <572218@nixpkgs.nixlore.dev>
References: <572218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572218/commits/c4cf1c0400ee4600b01bcf9168768a612ee59241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index 526c084c75bc..46384b7da87f 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "oscar";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchFromGitLab {
     owner = "CrimsonNape";
     repo = "oscar-sql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ivOEAP7/pc5yS6mhc/6ButbSjfFmOP4PM7c/S23oyYw=";
+    hash = "sha256-iRXOqCH3VZsUVWRifHcqyBd1q4oGKKeze/H1cGJt0k4=";
   };
 
   nativeBuildInputs = [
