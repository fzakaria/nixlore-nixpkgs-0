From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colima: 0.9.1 -> 0.10.1
Date: Sat, 28 Feb 2026 21:12:32 +0000
Message-ID: <495312.patch.f762fea72f9d@nixpkgs.nixlore.dev>
In-Reply-To: <495312@nixpkgs.nixlore.dev>
References: <495312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495312/commits/f762fea72f9d603c17f03ea7f7a35989ad4cc25c
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3828505ee37d3920a6c7cf7ab7e5661cbd7f304f)
---
 pkgs/by-name/co/colima/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index 8a9f01c4955e..94a2c75ae286 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule rec {
   pname = "colima";
-  version = "0.9.1";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "abiosoft";
     repo = "colima";
     tag = "v${version}";
-    hash = "sha256-oRhpABYyP4T6kfmvJ4llPXcXWrSbxU7uUfvXQhm2huc=";
+    hash = "sha256-WYwHqMPHRF17j7EfZzxHAMV0JPGZKLfJCn0axpuh5sc=";
     # We need the git revision
     leaveDotGit = true;
     postFetch = ''
@@ -36,7 +36,7 @@ buildGoModule rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
 
-  vendorHash = "sha256-ZwgzKCOEhgKK2LNRLjnWP6qHI4f6OGORvt3CREJf55I=";
+  vendorHash = "sha256-UAnQZyZ4EcIZz55jXUjkJDjq3s0uLPBnwUPyNcBV6aE=";
 
   # disable flaky Test_extractZones
   # https://hydra.nixos.org/build/212378003/log
