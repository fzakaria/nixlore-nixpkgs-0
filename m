From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igprof: 6.0.0 -> 6.0.1
Date: Fri, 09 Oct 2026 21:22:54 +0000
Message-ID: <572252.patch.c8c8119f6a99@nixpkgs.nixlore.dev>
In-Reply-To: <572252@nixpkgs.nixlore.dev>
References: <572252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572252/commits/c8c8119f6a9998c5d36ada763a613556942c06bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igprof/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igprof/package.nix b/pkgs/by-name/ig/igprof/package.nix
index 127d77148346..ef12eebc1110 100644
--- a/pkgs/by-name/ig/igprof/package.nix
+++ b/pkgs/by-name/ig/igprof/package.nix
@@ -9,14 +9,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "6.0.0";
+  version = "6.0.1";
   pname = "igprof";
 
   src = fetchFromGitHub {
     owner = "igprof";
     repo = "igprof";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RIDnilCoYlq0D9CBJKMX1zg1DBQ4RPcOlfGcZ2xosUo=";
+    hash = "sha256-0W2P1jXegTBHgLi+Qb2oYnaGRF9brlmKhKdXzWv+n2E=";
   };
 
   buildInputs = [
