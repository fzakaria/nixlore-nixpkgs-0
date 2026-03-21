From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-vault: remove fusermount replacement
Date: Sat, 21 Mar 2026 21:22:46 +0000
Message-ID: <502040.patch.0fe5a078306c@nixpkgs.nixlore.dev>
In-Reply-To: <502040@nixpkgs.nixlore.dev>
References: <502040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502040/commits/0fe5a078306c498c45e0134d450febb9a51cbca3
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-vault/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/kde/plasma/plasma-vault/default.nix b/pkgs/kde/plasma/plasma-vault/default.nix
index 96d1e1ca94ae..9ae129288028 100644
--- a/pkgs/kde/plasma/plasma-vault/default.nix
+++ b/pkgs/kde/plasma/plasma-vault/default.nix
@@ -17,7 +17,6 @@ mkKdeDerivation {
       cryfs = lib.getExe' cryfs "cryfs";
       encfs = lib.getExe' encfs "encfs";
       encfsctl = lib.getExe' encfs "encfsctl";
-      fusermount = lib.getExe' fuse "fusermount";
       gocryptfs = lib.getExe' gocryptfs "gocryptfs";
       lsof = lib.getExe lsof;
     })
