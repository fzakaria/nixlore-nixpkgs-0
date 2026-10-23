From: "Alexis (Poliorcetics) Bourget" <ab_contribs@poliorcetiq.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: 18.24.1 -> 18.24.2
Date: Fri, 23 Oct 2026 08:42:46 +0000
Message-ID: <577717.patch.6959bb1e46a9@nixpkgs.nixlore.dev>
In-Reply-To: <577717@nixpkgs.nixlore.dev>
References: <577717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577717/commits/6959bb1e46a9e8b3c9dade1eaca1b423d792bb26
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update atuin from 18.23.0 to 18.24.1.

Changelog: https://github.com/atuinsh/atuin/releases/tag/v18.24.2
---
 pkgs/by-name/at/atuin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index c6f6d50320ec..6f7decf95f8e 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atuin";
-  version = "18.24.1";
+  version = "18.24.2";
 
   src = fetchFromGitHub {
     owner = "atuinsh";
     repo = "atuin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p4Vjk4XZDYVaIEp13fz0AfhvtZ9to0H0OJMpdNH34I0=";
+    hash = "sha256-b6Uj3cPAu731lhrN8fOv4d0CpehT3bv7IOBmkbYrqfI=";
   };
 
-  cargoHash = "sha256-tZqIfdcOth0pBIfIvqfeSEtKqsmRPcwtuHWsjoPdt1c=";
+  cargoHash = "sha256-HkYI2+Yvjnw9pKeRsteyZeLhHHErTa1mvJL16NQVF3g=";
 
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
