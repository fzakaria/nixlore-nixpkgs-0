From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ccache: install docs to separate output
Date: Tue, 20 Oct 2026 00:56:24 +0000
Message-ID: <576177.patch.260e108bc8b1@nixpkgs.nixlore.dev>
In-Reply-To: <576177@nixpkgs.nixlore.dev>
References: <576177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576177/commits/260e108bc8b158ecea3f036a49aad90a426b5eee
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index b01ab23e3880..685a90b11e97 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+    "doc"
     "man"
   ];
 
