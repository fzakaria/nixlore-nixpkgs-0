From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] pulumiPackages: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:21 +0000
Message-ID: <521940.patch.32d4799cf9d7@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/32d4799cf9d788075b2ea0f17e59f81dedd45b6d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
index 0b6f1e3a573d..108faa8dea67 100644
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -7,13 +7,9 @@
 let
   mkBasePackage =
     {
-      pname,
       src,
-      version,
-      vendorHash,
       cmd,
       extraLdflags,
-      env,
       ...
     }@args:
     buildGoModule (
