From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-gyre.*: set pname
Date: Mon, 02 Feb 2026 12:10:35 +0000
Message-ID: <486256.patch.9b4db66cf64b@nixpkgs.nixlore.dev>
In-Reply-To: <486256@nixpkgs.nixlore.dev>
References: <486256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486256/commits/9b4db66cf64b1f63ff04178bd23fb60f8565fb8f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/tex-gyre/default.nix b/pkgs/data/fonts/tex-gyre/default.nix
index bc6a7a0336f3..5a972b0e3309 100644
--- a/pkgs/data/fonts/tex-gyre/default.nix
+++ b/pkgs/data/fonts/tex-gyre/default.nix
@@ -14,7 +14,7 @@ let
       outputHash,
     }:
     stdenv.mkDerivation {
-      name = "tex-gyre-${variant}-${version}";
+      pname = "tex-gyre-${variant}";
       inherit version;
 
       src = fetchzip {
