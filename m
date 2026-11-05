From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwvucontrol: update broken hashes
Date: Thu, 05 Nov 2026 01:39:53 +0000
Message-ID: <583421.patch.d761a304939e@nixpkgs.nixlore.dev>
In-Reply-To: <583421@nixpkgs.nixlore.dev>
References: <583421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583421/commits/d761a304939e979a32d7a9eee7dd7d32701b529d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwvucontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwvucontrol/package.nix b/pkgs/by-name/pw/pwvucontrol/package.nix
index ecd01f7ceeb6..6b88a38372b0 100644
--- a/pkgs/by-name/pw/pwvucontrol/package.nix
+++ b/pkgs/by-name/pw/pwvucontrol/package.nix
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "saivert";
     repo = "pwvucontrol";
     tag = finalAttrs.version;
-    hash = "sha256-Y5O/KkYYNDysZ3H0vk0qj2DOkmx/Z4vJELr9oydxpt8=";
+    hash = "sha256-azIFZx4CVQWuVjSP13WojFqNCQNMBTXTcvlla9NHjU8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-pw7UrD4EFd04mxy8Cz3tif+lzlnemIjFkB7VVOnAA1E=";
+    hash = "sha256-IDUEz1/EyV9JYY+bj+ksFpv15QPQ9pSSf9XgXVCaSGs=";
   };
 
   postPatch = ''
