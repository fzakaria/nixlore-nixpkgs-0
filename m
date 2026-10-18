From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgit2: enable strictDeps, __structuredAttrs
Date: Sun, 18 Oct 2026 18:24:14 +0000
Message-ID: <575696.patch.7f89082d1cca@nixpkgs.nixlore.dev>
In-Reply-To: <575696@nixpkgs.nixlore.dev>
References: <575696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575696/commits/7f89082d1cca52ac1554c52ee1a3c19e353be372
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libgit2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 2bf5b5cdf4ca..45f9c529e4bf 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.9.7";
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "lib"
     "dev"
