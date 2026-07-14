From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sox: fix version scheme
Date: Tue, 14 Jul 2026 17:30:03 +0000
Message-ID: <541888.patch.60451d9fcf55@nixpkgs.nixlore.dev>
In-Reply-To: <541888@nixpkgs.nixlore.dev>
References: <541888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541888/commits/60451d9fcf5531a68fa146555189a5782f1289e6
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
index ff27759ea250..87aca6e24e06 100644
--- a/pkgs/by-name/so/sox/package.nix
+++ b/pkgs/by-name/so/sox/package.nix
@@ -38,7 +38,7 @@
 
 stdenv.mkDerivation {
   pname = "sox";
-  version = "unstable-2021-05-09";
+  version = "14.4.2-unstable-2021-05-09";
 
   src = fetchgit {
     # not really needed, but when this src was updated from `fetchurl ->
