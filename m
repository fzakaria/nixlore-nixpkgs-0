From: "MJ Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nut: hardcode pidpath
Date: Wed, 10 Jun 2026 03:16:10 +0000
Message-ID: <530197.patch.e9731b282f47@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197/commits/e9731b282f47376210dd64649c49a41e21da74bc
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nut/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index 1be7f82305a6..b1cd6a003cee 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdtmpfilesdir=$(out)/lib/tmpfiles.d"
     "--with-systemdsysusersdir=$(out)/lib/sysusers.d/"
     "--with-udev-dir=$(out)/etc/udev"
+    "--with-pidpath=/run"
     "--with-user=nutmon"
     "--with-group=nutmon"
   ]
