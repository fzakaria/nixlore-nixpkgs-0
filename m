From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmicrohttpd: enable structuredAttrs
Date: Tue, 11 Aug 2026 11:44:37 +0000
Message-ID: <551453.patch.bbbd74c54dfb@nixpkgs.nixlore.dev>
In-Reply-To: <551453@nixpkgs.nixlore.dev>
References: <551453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551453/commits/bbbd74c54dfbc4dacd367ea9c8c2e4ec38e43dbf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmicrohttpd/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libmicrohttpd/generic.nix b/pkgs/development/libraries/libmicrohttpd/generic.nix
index a9d3355336cf..fd1fa25ee207 100644
--- a/pkgs/development/libraries/libmicrohttpd/generic.nix
+++ b/pkgs/development/libraries/libmicrohttpd/generic.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Disabled because the tests can time-out.
   doCheck = false;
 
+  __structuredAttrs = true;
+
   meta =
 
     {
