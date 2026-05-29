From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix: pin to use boost189
Date: Fri, 29 May 2026 14:47:48 +0000
Message-ID: <525607.patch.f42f38342cff@nixpkgs.nixlore.dev>
In-Reply-To: <525607@nixpkgs.nixlore.dev>
References: <525607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525607/commits/f42f38342cffb23c7175c976fd21736903fd8bfa
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/issues/16180
---
 pkgs/tools/package-management/nix/dependencies.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index ed5a63ce3ecf..72a26aa27242 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -34,5 +34,8 @@ regular@{
       # only a stripped down version is built which takes a lot less resources to build
       requiredSystemFeatures = [ ];
     };
+
+    # https://github.com/NixOS/nix/issues/16180
+    boost = pkgs.boost189;
   };
 }
