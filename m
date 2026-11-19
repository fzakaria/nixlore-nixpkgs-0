From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zsh-patina: 1.11.0 -> 1.12.0
Date: Thu, 19 Nov 2026 16:31:56 +0000
Message-ID: <590515.patch.a8888dc9cdeb@nixpkgs.nixlore.dev>
In-Reply-To: <590515@nixpkgs.nixlore.dev>
References: <590515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590515/commits/a8888dc9cdeb66c23b4471afde335212c4a6e849
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-patina/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
index a4c0ed1d4d92..dee427eb10f3 100644
--- a/pkgs/by-name/zs/zsh-patina/package.nix
+++ b/pkgs/by-name/zs/zsh-patina/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zsh-patina";
-  version = "1.11.0";
+  version = "1.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "michel-kraemer";
     repo = "zsh-patina";
     tag = finalAttrs.version;
-    hash = "sha256-Bu5Vy71Fl1RezCjCTx1JCCuPacfTfbygK8N/bJAVKLY=";
+    hash = "sha256-QJEGV/kJJUhDnISl5SU4uX1hpHlrdb0Ibax5RnuqYIE=";
   };
 
-  cargoHash = "sha256-By1EAhQ9DLIyavPWgNCYv30arOhTXrbyHMoGbNAHWMo=";
+  cargoHash = "sha256-RDmNKWDV+IyP9pcWHhAef4JEq3mGIEPCQx5enZ0iF6E=";
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
