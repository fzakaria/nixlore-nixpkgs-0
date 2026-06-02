From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] compsize: add `man` output
Date: Tue, 02 Jun 2026 16:45:52 +0000
Message-ID: <527207.patch.0f05671f5e36@nixpkgs.nixlore.dev>
In-Reply-To: <527207@nixpkgs.nixlore.dev>
References: <527207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527207/commits/0f05671f5e3671e1c4c76521137ce856a73f256b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compsize/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/compsize/package.nix b/pkgs/by-name/co/compsize/package.nix
index a3689b475144..408ad2f37e1c 100644
--- a/pkgs/by-name/co/compsize/package.nix
+++ b/pkgs/by-name/co/compsize/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation {
     ./btrfs-progs-6-10-1.patch
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   buildInputs = [ btrfs-progs ];
 
   installFlags = [
