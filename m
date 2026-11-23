From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] shadow: enable structuredAttrs
Date: Mon, 23 Nov 2026 02:56:57 +0000
Message-ID: <591949.patch.dd472612a217@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949/commits/dd472612a2178bcb5864b1ab247b1415c4b3207f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb55928b0c02b404e31110a73f83cc0e955c1019)
---
 pkgs/by-name/sh/shadow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 8e7b96d1dcb9..4493416a5e43 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.buildPlatform != stdenv.hostPlatform
   ) stdenv.shellPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/shadow-maint/shadow";
     description = "Suite containing authentication-related tools such as passwd and su";
