From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harper: set __structuredAttrs and strictDeps = true
Date: Tue, 28 Jul 2026 22:26:54 +0000
Message-ID: <546850.patch.c47c09023068@nixpkgs.nixlore.dev>
In-Reply-To: <546850@nixpkgs.nixlore.dev>
References: <546850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546850/commits/c47c0902306888a9afacc43df65ca1d91fa14c8e
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index 32c78bac82a2..9aa68c9cf85b 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -10,6 +10,8 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "harper";
   version = "2.7.0";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Automattic";
