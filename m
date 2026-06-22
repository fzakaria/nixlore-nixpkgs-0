From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.bluesky-pds: migrate to systemd-nspawn
Date: Mon, 22 Jun 2026 09:19:47 +0000
Message-ID: <534188.patch.1908d92d4aca@nixpkgs.nixlore.dev>
In-Reply-To: <534188@nixpkgs.nixlore.dev>
References: <534188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534188/commits/1908d92d4acacb7ca8773a04145bc160e763dc4d
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bluesky-pds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/bluesky-pds.nix b/nixos/tests/bluesky-pds.nix
index b74c74955f54..aa791a43c27b 100644
--- a/nixos/tests/bluesky-pds.nix
+++ b/nixos/tests/bluesky-pds.nix
@@ -2,7 +2,7 @@
 {
   name = "PDS";
 
-  nodes.machine = {
+  containers.machine = {
     services.bluesky-pds = {
       enable = true;
       settings = {
