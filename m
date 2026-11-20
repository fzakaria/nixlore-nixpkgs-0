From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libproxy: enable structuredAttrs
Date: Fri, 20 Nov 2026 12:05:37 +0000
Message-ID: <590833.patch.40d2f1e73af0@nixpkgs.nixlore.dev>
In-Reply-To: <590833@nixpkgs.nixlore.dev>
References: <590833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590833/commits/40d2f1e73af069dc44492a33dc5f0f8e64d63894
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libproxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libproxy/package.nix b/pkgs/by-name/li/libproxy/package.nix
index 5397e4e0d688..06dd57f395e1 100644
--- a/pkgs/by-name/li/libproxy/package.nix
+++ b/pkgs/by-name/li/libproxy/package.nix
@@ -130,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
       ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library that provides automatic proxy configuration management";
     homepage = "https://libproxy.github.io/libproxy/";
