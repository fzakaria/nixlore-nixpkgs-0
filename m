From: "Benjamin" <gabonnie1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests: register robloxapid test in all-tests.nix
Date: Sun, 16 Nov 2025 07:09:16 +0000
Message-ID: <462157.patch.35ed3b29522b@nixpkgs.nixlore.dev>
In-Reply-To: <462157@nixpkgs.nixlore.dev>
References: <462157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462157/commits/35ed3b29522bdd96714cc339b491a47eed01bd22
X-GitHub-Login: t7ru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3ebcadf90136..eaa36ae0f912 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1334,6 +1334,7 @@ in
   rke2 = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./rke2 { };
   rkvm = handleTest ./rkvm { };
   rmfakecloud = runTest ./rmfakecloud.nix;
+  robloxapid = runTest ./robloxapid.nix;
   robustirc-bridge = runTest ./robustirc-bridge.nix;
   rosenpass = runTest ./rosenpass.nix;
   roundcube = runTest ./roundcube.nix;
