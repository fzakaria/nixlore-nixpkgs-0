From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixosTests.chromium: run with nspawn
Date: Thu, 29 Oct 2026 18:56:50 +0000
Message-ID: <580634.patch.94528f73aba7@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634/commits/94528f73aba751c6f73f01a870b6ddfc348cafad
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index 0ec4b55f42ea..b1df6c36f008 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -16,7 +16,7 @@
     inherit (chromiumPackage.meta) timeout;
   };
 
-  nodes.machine =
+  containers.machine =
     { config, ... }:
 
     {
