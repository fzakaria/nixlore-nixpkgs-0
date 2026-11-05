From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsystemtap: enable strictDeps
Date: Thu, 05 Nov 2026 10:23:49 +0000
Message-ID: <583556.patch.13c7c8e702c8@nixpkgs.nixlore.dev>
In-Reply-To: <583556@nixpkgs.nixlore.dev>
References: <583556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583556/commits/13c7c8e702c84bf53549a46d5343f1f3c5b710d7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsystemtap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsystemtap/package.nix b/pkgs/by-name/li/libsystemtap/package.nix
index d569ea873087..97d6e6aac2ec 100644
--- a/pkgs/by-name/li/libsystemtap/package.nix
+++ b/pkgs/by-name/li/libsystemtap/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ elfutils ];
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
