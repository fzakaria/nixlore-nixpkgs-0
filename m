From: "James Alseth" <james@jalseth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscrypt-proxy: pin Arch patch to 2.1.20 commit
Date: Wed, 25 Nov 2026 03:54:03 +0000
Message-ID: <592807.patch.ebf3bf4c9af3@nixpkgs.nixlore.dev>
In-Reply-To: <592807@nixpkgs.nixlore.dev>
References: <592807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592807/commits/ebf3bf4c9af3136c636cd718d09250d77d02e709
X-GitHub-Login: jalseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching from main breaks the hash whenever Arch updates the patch.
---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 4d46cb5ce1d8..018ae3c9d3c2 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -21,7 +21,7 @@ buildGo127Module (finalAttrs: {
 
   patches = [
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/dnscrypt-proxy/-/raw/main/0001-Make-configuration-file-hierarchy-compliant.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/dnscrypt-proxy/-/raw/65e96c292eba732f38d087798a342a4aaeb89ec4/0001-Make-configuration-file-hierarchy-compliant.patch";
       hash = "sha256-DDHDEd812ko7qYgu0zTn4toek9KZRVQEarxZIe1Mrcg=";
     })
   ];
