From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: enable strictDeps, __structuredAttrs
Date: Sun, 18 Oct 2026 18:25:01 +0000
Message-ID: <575697.patch.9aced67273bb@nixpkgs.nixlore.dev>
In-Reply-To: <575697@nixpkgs.nixlore.dev>
References: <575697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575697/commits/9aced67273bbf9797a6bd90561f794dceac13a09
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libsodium/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index eef03b5648f1..f06413a43178 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
   version = "1.0.22-unstable-2026-09-28";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
