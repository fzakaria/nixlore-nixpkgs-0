From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] kata-runtime: document why OpenVMM is disabled
Date: Sat, 10 Oct 2026 14:03:03 +0000
Message-ID: <572500.patch.d25e54cc9958@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/d25e54cc9958f0ffec6eae2e46a093413020d439
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 967844a883b8..3db54cff6f7e 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "HYPERVISOR=qemu"
     "LIBC=gnu"
     "QEMUPATH=${qemu_kvm}/bin/${qemuSystemBinary}"
-    # OpenVMM is an Azure specific integration pulling in extra dependencies
+    # OpenVMM is Azure specific, and the openvmm package is too outdated (0-unstable-2025-03-13) to be used here
     "USE_OPENVMM=false"
   ];
 
