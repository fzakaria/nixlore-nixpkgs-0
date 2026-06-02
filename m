From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] compsize: `__structuredAttrs`, `strictDeps`, `enableParallelBuilding`
Date: Tue, 02 Jun 2026 16:45:53 +0000
Message-ID: <527207.patch.67936cc4f741@nixpkgs.nixlore.dev>
In-Reply-To: <527207@nixpkgs.nixlore.dev>
References: <527207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527207/commits/67936cc4f7415aca1d8dba832f08f3eac55c4920
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compsize/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/compsize/package.nix b/pkgs/by-name/co/compsize/package.nix
index 408ad2f37e1c..13d736337294 100644
--- a/pkgs/by-name/co/compsize/package.nix
+++ b/pkgs/by-name/co/compsize/package.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation {
     ./btrfs-progs-6-10-1.patch
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   outputs = [
     "out"
     "man"
