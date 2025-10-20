From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tests/tuliprox: reduce verboseness
Date: Mon, 20 Oct 2025 13:04:30 +0000
Message-ID: <453861.patch.aaa5f8f85e1e@nixpkgs.nixlore.dev>
In-Reply-To: <453861@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861/commits/aaa5f8f85e1ee13b61cea09df3adb61af3db0210
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tuliprox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/tuliprox.nix b/nixos/tests/tuliprox.nix
index ba1ced958fd1..425b06e0fd83 100644
--- a/nixos/tests/tuliprox.nix
+++ b/nixos/tests/tuliprox.nix
@@ -14,6 +14,6 @@
   testScript = ''
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_open_port(8901)
-    machine.succeed("curl -vvv -s http://127.0.0.1:8901/")
+    machine.succeed("curl -v -s http://127.0.0.1:8901/")
   '';
 }
