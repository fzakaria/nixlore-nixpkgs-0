From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sox: Remove src.name since going trough staging
Date: Tue, 14 Jul 2026 17:30:04 +0000
Message-ID: <541888.patch.df0809760caf@nixpkgs.nixlore.dev>
In-Reply-To: <541888@nixpkgs.nixlore.dev>
References: <541888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541888/commits/df0809760cafcbb215f566f33227560605a6a3e4
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
index 87aca6e24e06..264599cddbc3 100644
--- a/pkgs/by-name/so/sox/package.nix
+++ b/pkgs/by-name/so/sox/package.nix
@@ -41,10 +41,6 @@ stdenv.mkDerivation {
   version = "14.4.2-unstable-2021-05-09";
 
   src = fetchgit {
-    # not really needed, but when this src was updated from `fetchurl ->
-    # fetchgit`, we spared the mass rebuild by changing this `name` and
-    # therefor merge this to `master` and not to `staging`.
-    name = "source";
     url = "https://git.code.sf.net/p/sox/code";
     rev = "42b3557e13e0fe01a83465b672d89faddbe65f49";
     hash = "sha256-9cpOwio69GvzVeDq79BSmJgds9WU5kA/KUlAkHcpN5c=";
