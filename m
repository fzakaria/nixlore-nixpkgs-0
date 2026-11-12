From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/libreqos: set to x86_64-linux only
Date: Thu, 12 Nov 2026 19:21:09 +0000
Message-ID: <587324.patch.5f9c0f53708e@nixpkgs.nixlore.dev>
In-Reply-To: <587324@nixpkgs.nixlore.dev>
References: <587324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587324/commits/5f9c0f53708edbd6ef01fa8792cfccbf295bb7a6
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7c3d002fb579..d60198595b5e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1030,7 +1030,7 @@ in
   libinput = runTest ./libinput.nix;
   librechat = runTest ./librechat.nix;
   librenms = runTest ./librenms.nix;
-  libreqos = runTest ./libreqos.nix;
+  libreqos = runTestOn [ "x86_64-linux" ] ./libreqos.nix;
   libresprite = runTest ./libresprite.nix;
   libreswan = runTest ./libreswan.nix;
   libreswan-nat = runTest ./libreswan-nat.nix;
