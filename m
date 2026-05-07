From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.ncps: wait for harmonia.socket instead of service
Date: Thu, 07 May 2026 23:13:41 +0000
Message-ID: <517845.patch.95fffaa13caa@nixpkgs.nixlore.dev>
In-Reply-To: <517845@nixpkgs.nixlore.dev>
References: <517845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517845/commits/95fffaa13caa9c02bc29ac2cc117ce8f51e70817
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ncps.nix b/nixos/tests/ncps.nix
index ecda50d5f92d..87b1c33424b8 100644
--- a/nixos/tests/ncps.nix
+++ b/nixos/tests/ncps.nix
@@ -66,7 +66,7 @@
     ''
       start_all()
 
-      harmonia.wait_for_unit("harmonia.service")
+      harmonia.wait_for_unit("harmonia.socket")
 
       ncps.wait_for_unit("ncps.service")
 
