From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.music-assistant: run in nspawn container
Date: Mon, 18 May 2026 00:06:04 +0000
Message-ID: <521404.patch.d47356a647a9@nixpkgs.nixlore.dev>
In-Reply-To: <521404@nixpkgs.nixlore.dev>
References: <521404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521404/commits/d47356a647a91bc8811b3968ffb921282c1617d2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/music-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/music-assistant.nix b/nixos/tests/music-assistant.nix
index ac667ee95303..b307e97d6db2 100644
--- a/nixos/tests/music-assistant.nix
+++ b/nixos/tests/music-assistant.nix
@@ -7,7 +7,7 @@
   name = "music-assistant";
   meta.maintainers = with lib.maintainers; [ hexa ];
 
-  nodes.machine = {
+  containers.machine = {
     services.music-assistant = {
       enable = true;
     };
