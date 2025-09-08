From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] k3s: replace `systemd` with `systemdMinimal`
Date: Mon, 08 Sep 2025 19:40:36 +0000
Message-ID: <441287.patch.34a08d713872@nixpkgs.nixlore.dev>
In-Reply-To: <441287@nixpkgs.nixlore.dev>
References: <441287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441287/commits/34a08d71387273054cd7bf03b1c4219e59da88b6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index ce86f5f88b50..ca7abb1723b5 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -69,7 +69,7 @@ lib:
   socat,
   sqlite,
   stdenv,
-  systemd,
+  systemdMinimal,
   util-linuxMinimal,
   yq-go,
   zstd,
@@ -380,7 +380,7 @@ buildGoModule (finalAttrs: {
 
   k3sKillallDeps = [
     bash
-    systemd
+    systemdMinimal
     procps
     coreutils
     gnugrep
