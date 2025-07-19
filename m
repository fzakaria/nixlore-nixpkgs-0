From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] libc: remove outdated comment
Date: Sat, 19 Jul 2025 22:01:57 +0000
Message-ID: <426772.patch.a0c6cf26f640@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/a0c6cf26f640df2ac52ccd90aa52311cd6cab60b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack was removed recently. The comment doesn't describe anything
useful now.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee13494bd4d..28fb9279daa7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8122,8 +8122,6 @@ with pkgs;
   libc =
     let
       inherit (stdenv.hostPlatform) libc;
-      # libc is hackily often used from the previous stage. This `or`
-      # hack fixes the hack, *sigh*.
     in
     if libc == null then
       null
