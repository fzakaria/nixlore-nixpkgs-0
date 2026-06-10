From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aocl-utils: fix version to 5.3, not 5.3.0
Date: Wed, 10 Jun 2026 21:40:51 +0000
Message-ID: <530523.patch.72374744fa0b@nixpkgs.nixlore.dev>
In-Reply-To: <530523@nixpkgs.nixlore.dev>
References: <530523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530523/commits/72374744fa0b80864b945da76b530c9ba75d5c7e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change hydra fails to fetch nonexistent tag:
https://hydra.nixos.org/build/330676530
---
 pkgs/by-name/ao/aocl-utils/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ao/aocl-utils/package.nix b/pkgs/by-name/ao/aocl-utils/package.nix
index dcff570719f4..91c57e39d18a 100644
--- a/pkgs/by-name/ao/aocl-utils/package.nix
+++ b/pkgs/by-name/ao/aocl-utils/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aocl-utils";
-  version = "5.3.0";
+  version = "5.3";
 
   src = fetchFromGitHub {
     owner = "amd";
