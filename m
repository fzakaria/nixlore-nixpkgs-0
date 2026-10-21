From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dnscrypt-proxy: enable check phase
Date: Wed, 21 Oct 2026 04:35:43 +0000
Message-ID: <576681.patch.559c51a70837@nixpkgs.nixlore.dev>
In-Reply-To: <576681@nixpkgs.nixlore.dev>
References: <576681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576681/commits/559c51a7083761d07252a85d23d8a3fb3294abab
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index c619d4c82c32..4d46cb5ce1d8 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -12,8 +12,6 @@ buildGo127Module (finalAttrs: {
 
   vendorHash = null;
 
-  doCheck = false;
-
   src = fetchFromGitHub {
     owner = "DNSCrypt";
     repo = "dnscrypt-proxy";
