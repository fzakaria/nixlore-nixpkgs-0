From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libaom: strictDeps, __structuredAttrs
Date: Wed, 23 Sep 2026 06:48:45 +0000
Message-ID: <566090.patch.d4eba5801e8b@nixpkgs.nixlore.dev>
In-Reply-To: <566090@nixpkgs.nixlore.dev>
References: <566090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566090/commits/d4eba5801e8ba6aded349d4eedf400489a5bc5eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5898aaf4154cffe9fd936307c8c8b5911102ec5)
---
 pkgs/by-name/li/libaom/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 739ac4320eaa..9dfe847d606a 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -96,6 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $static $out
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "bin"
