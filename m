From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: ensure run-virtiofsd-qemu changes request nixos/test-driver
Date: Fri, 13 Nov 2026 17:24:03 +0000
Message-ID: <587768.patch.7b26ecad9792@nixpkgs.nixlore.dev>
In-Reply-To: <587768@nixpkgs.nixlore.dev>
References: <587768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587768/commits/7b26ecad97923c31d715f4e6bec75c731c8c74e3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 4d9b304a58a8..f88777010c7b 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -530,6 +530,7 @@ pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @4evy @johnrtitor
 /nixos/lib/testing                                          @NixOS/test-driver
 /nixos/tests/nixos-test-driver                              @NixOS/test-driver
 /nixos/modules/virtualisation/nspawn-container/run-nspawn   @NixOS/test-driver
+/nixos/modules/virtualisation/run-virtiofsd-qemu            @NixOS/test-driver
 
 # Boot security
 /pkgs/by-name/au/autopen    @NixOS/boot-security
