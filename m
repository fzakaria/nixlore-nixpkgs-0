From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kata-runtime: build for the gnu target
Date: Sat, 10 Oct 2026 14:03:02 +0000
Message-ID: <572500.patch.f6125bd1576f@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/f6125bd1576f6a2d9b4eb0aa7526117f2edeb61b
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 63992cd9844b..967844a883b8 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "PREFIX=${placeholder "out"}"
     "BINDIR=${placeholder "out"}/bin"
     "HYPERVISOR=qemu"
+    "LIBC=gnu"
     "QEMUPATH=${qemu_kvm}/bin/${qemuSystemBinary}"
     # OpenVMM is an Azure specific integration pulling in extra dependencies
     "USE_OPENVMM=false"
