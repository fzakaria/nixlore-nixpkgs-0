From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: remove boot-stage1
Date: Fri, 16 Oct 2026 08:18:57 +0000
Message-ID: <574756.patch.9e2b719c19f2@nixpkgs.nixlore.dev>
In-Reply-To: <574756@nixpkgs.nixlore.dev>
References: <574756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574756/commits/9e2b719c19f205d416c967da850206ece4278484
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken since kernel module signing was merged in 2d935f16d5ad8978e7381f7f657c813bae3e0fdd

scripted stage1 is deprecated and will removed in 26.11 anyway
---
 nixos/release-combined.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index a1925f87d2d9..c7051115a833 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -79,7 +79,6 @@ rec {
         (onFullSupported "nixos.tests.acme.dns01")
         (onSystems [ "x86_64-linux" ] "nixos.tests.boot.biosCdrom")
         (onSystems [ "x86_64-linux" ] "nixos.tests.boot.biosUsb")
-        (onFullSupported "nixos.tests.boot-stage1")
         (onFullSupported "nixos.tests.boot.uefiCdrom")
         (onFullSupported "nixos.tests.boot.uefiUsb")
         (onFullSupported "nixos.tests.chromium")
