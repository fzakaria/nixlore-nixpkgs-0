From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: 18.24.1 -> 18.24.2 https://github.com/atuinsh/atuin/releases/tag/v18.24.2
Date: Thu, 22 Oct 2026 16:47:10 +0000
Message-ID: <577449.patch.6b842e39bf6d@nixpkgs.nixlore.dev>
In-Reply-To: <577449@nixpkgs.nixlore.dev>
References: <577449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577449/commits/6b842e39bf6d28a694c5a403b07bae024c2e8f92
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
