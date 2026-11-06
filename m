From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyparty: drop unused pillow-jpls dependency
Date: Fri, 06 Nov 2026 22:56:14 +0000
Message-ID: <584191.patch.4ad534c10159@nixpkgs.nixlore.dev>
In-Reply-To: <584191@nixpkgs.nixlore.dev>
References: <584191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584191/commits/4ad534c10159f478d00961168e85743b74608ded
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No trace of a pillow-jpls can be found in upstream sources.
---
 pkgs/by-name/co/copyparty/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 7d5f49ba0b65..30b72f1cbdc6 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -97,7 +97,6 @@ python3Packages.buildPythonApplication rec {
     ++ lib.optional withCertgen cfssl
     ++ (lib.optionals withThumbnails [
       pillow
-      pillow-jpls
       pillow-heif
       rawpy
     ])
