From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-gc: fix version
Date: Wed, 29 Jul 2026 02:30:00 +0000
Message-ID: <546926.patch.2ba4b40640ca@nixpkgs.nixlore.dev>
In-Reply-To: <546926@nixpkgs.nixlore.dev>
References: <546926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546926/commits/2ba4b40640ca249380ff1e4c708ab17e609fab90
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/gc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/gc.nix b/pkgs/applications/virtualization/docker/gc.nix
index f6c7e9030a14..a1c3daacb9d0 100644
--- a/pkgs/applications/virtualization/docker/gc.nix
+++ b/pkgs/applications/virtualization/docker/gc.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation {
   pname = "docker-gc";
-  version = "unstable-2015-10-5";
+  version = "0.1.0-unstable-2015-10-05";
 
   src = fetchFromGitHub {
     owner = "spotify";
