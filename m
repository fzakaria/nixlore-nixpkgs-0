From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atheme: 7.2.12-unstable-2026-07-30 -> 7.2.12-unstable-2026-08-18
Date: Tue, 18 Aug 2026 10:05:16 +0000
Message-ID: <553860.patch.a0586252f2ba@nixpkgs.nixlore.dev>
In-Reply-To: <553860@nixpkgs.nixlore.dev>
References: <553860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553860/commits/a0586252f2ba6830cc70da43e9b91d63636a976f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atheme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atheme/package.nix b/pkgs/by-name/at/atheme/package.nix
index 885b40f9423b..3dfa23fe249b 100644
--- a/pkgs/by-name/at/atheme/package.nix
+++ b/pkgs/by-name/at/atheme/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atheme";
-  version = "7.2.12-unstable-2026-07-30";
+  version = "7.2.12-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "atheme";
     repo = "atheme";
-    rev = "bb8b8733b4ab04375b33269fab0d29677eed0922";
-    hash = "sha256-emjAsCPl+4/6JDwO4Cd1kDg9deaKonROQpeVHDVim8Y=";
+    rev = "88de242f4755394746444c7bd28da15127d976d2";
+    hash = "sha256-fX86+8I96FiysiCNJNCFK682GM0T5UJHpA7FjqKNbnE=";
     # for modules and pinned libmowgli
     fetchSubmodules = true;
     # configure checks for git tree
