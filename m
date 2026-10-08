From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] asciinema: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:36:57 +0000
Message-ID: <571730.patch.bf97ce13aa4e@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/bf97ce13aa4e6a0a035dded423fc8b7bccb0200f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/as/asciinema/package.nix b/pkgs/by-name/as/asciinema/package.nix
index 4f4fab462d49..491334cc16ba 100644
--- a/pkgs/by-name/as/asciinema/package.nix
+++ b/pkgs/by-name/as/asciinema/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ASCIINEMA_GEN_DIR = "gendir";
 
-  strictDeps = true;
-
   nativeCheckInputs = [ python3 ];
   nativeBuildInputs = [ installShellFiles ];
 
