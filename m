From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/48] xmpp-dns: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:45 +0000
Message-ID: <571819.patch.6ba9970a46e9@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/6ba9970a46e963856414622ef299b0b689c822b8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmpp-dns/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmpp-dns/package.nix b/pkgs/by-name/xm/xmpp-dns/package.nix
index e358d3cef68d..4a4d0fd363f7 100644
--- a/pkgs/by-name/xm/xmpp-dns/package.nix
+++ b/pkgs/by-name/xm/xmpp-dns/package.nix
@@ -9,7 +9,6 @@ buildGoModule (finalAttrs: {
   pname = "xmpp-dns";
   version = "0.6.4";
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
