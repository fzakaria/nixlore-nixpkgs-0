From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.buildbot: switch to containers
Date: Sun, 17 May 2026 22:48:10 +0000
Message-ID: <521391.patch.7703e8de6091@nixpkgs.nixlore.dev>
In-Reply-To: <521391@nixpkgs.nixlore.dev>
References: <521391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521391/commits/7703e8de6091fa55b4dd84bd49e94b66f2eba3cb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/buildbot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
index 1f734199c103..9dfe951e4e5d 100644
--- a/nixos/tests/buildbot.nix
+++ b/nixos/tests/buildbot.nix
@@ -3,7 +3,7 @@
 {
   name = "buildbot";
 
-  nodes = {
+  containers = {
     bbmaster =
       { pkgs, ... }:
       {
