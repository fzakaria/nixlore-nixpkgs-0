From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-09-03 -> 2026-09-04
Date: Wed, 09 Sep 2026 15:39:06 +0000
Message-ID: <561637.patch.f0af2ceaf281@nixpkgs.nixlore.dev>
In-Reply-To: <561637@nixpkgs.nixlore.dev>
References: <561637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561637/commits/f0af2ceaf28169fe6366eee7c972fb11131ad164
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 77f39c5274f7..2a0c2a6397bd 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-09-03";
+  version = "2026-09-04";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-xlCeoBzd5+p/++0JGYYy+eHWiC+41rce1gzcJycHskg=";
+    hash = "sha256-/drTJPDwlF6w57rV/w4GZme7U1k3f7l0drrdt31sgXM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
