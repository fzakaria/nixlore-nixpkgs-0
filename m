From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] numactl: enable structuredAttrs
Date: Mon, 16 Nov 2026 13:24:04 +0000
Message-ID: <589013.patch.7a977c03c8c6@nixpkgs.nixlore.dev>
In-Reply-To: <589013@nixpkgs.nixlore.dev>
References: <589013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589013/commits/7a977c03c8c651a3d5fd3318874aa44453643d9b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numactl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nu/numactl/package.nix b/pkgs/by-name/nu/numactl/package.nix
index 47ee1af1f0ed..34739236bab7 100644
--- a/pkgs/by-name/nu/numactl/package.nix
+++ b/pkgs/by-name/nu/numactl/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
   # building ~5% slower until reboot. Ugh!
   doCheck = false; # never ever!
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library and tools for non-uniform memory access (NUMA) machines";
     homepage = "https://github.com/numactl/numactl";
