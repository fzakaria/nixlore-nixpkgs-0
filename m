From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gtk-gnutella: enable strictDeps && structured attrs
Date: Wed, 20 May 2026 23:59:40 +0000
Message-ID: <522424.patch.f4d58b57ded3@nixpkgs.nixlore.dev>
In-Reply-To: <522424@nixpkgs.nixlore.dev>
References: <522424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522424/commits/f4d58b57ded3f0c6acab9a5f5364fb5386afe0c0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly for nixpkgs-vet in #522424, but is also justified anyway.
---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
index 08127075b409..82934d9cd2a3 100644
--- a/pkgs/by-name/gt/gtk-gnutella/package.nix
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -18,6 +18,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk-gnutella";
   version = "1.2.2";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gtk-gnutella";
