From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: mark darwin as broken
Date: Sat, 16 May 2026 19:56:33 +0000
Message-ID: <521075.patch.2b19d9fe2931@nixpkgs.nixlore.dev>
In-Reply-To: <521075@nixpkgs.nixlore.dev>
References: <521075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521075/commits/2b19d9fe293115414878053e4ee8aeab054fb158
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 15905539e62c..9a8cda9e9610 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
         darwin
         illumos
       ];
+    broken = stdenv.isDarwin;
     maintainers = with lib.maintainers; [
       thoughtpolice
       vifino
