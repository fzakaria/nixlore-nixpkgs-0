From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bpftools: enable strictDeps
Date: Sun, 01 Nov 2026 13:42:47 +0000
Message-ID: <581764.patch.23c0d826889e@nixpkgs.nixlore.dev>
In-Reply-To: <581764@nixpkgs.nixlore.dev>
References: <581764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581764/commits/23c0d826889e1458ce5c244e60470a443f48cb2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index ea8d3e8ea331..20cee875785c 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
       readline
     ];
+  strictDeps = true;
 
   preConfigure = ''
     patchShebangs scripts/bpf_doc.py
