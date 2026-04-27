From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/angrr: fix a typo in nixos test
Date: Mon, 27 Apr 2026 09:48:01 +0000
Message-ID: <513962.patch.e8cb691e0e3d@nixpkgs.nixlore.dev>
In-Reply-To: <513962@nixpkgs.nixlore.dev>
References: <513962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513962/commits/e8cb691e0e3d1e6e49bb5ea3bec6e4f11ca25266
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/angrr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/angrr.nix b/nixos/tests/angrr.nix
index 300f3643b0ba..362ffe276872 100644
--- a/nixos/tests/angrr.nix
+++ b/nixos/tests/angrr.nix
@@ -95,7 +95,7 @@ in
     machine.succeed("su normal --command 'nix build /run/current-system --out-link /tmp/result-user-auto-gc-root-2'")
 
     machine.systemctl("start nix-gc.service")
-    # Not auto gc root will be removed
+    # No auto gc root will be removed
     machine.succeed("readlink /tmp/result-root-auto-gc-root-1")
     machine.succeed("readlink /tmp/result-root-auto-gc-root-2")
     machine.succeed("readlink /tmp/result-user-auto-gc-root-1")
