From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkade: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:34:22 +0000
Message-ID: <599944.patch.c8fe51440b49@nixpkgs.nixlore.dev>
In-Reply-To: <599944@nixpkgs.nixlore.dev>
References: <599944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599944/commits/c8fe51440b49dd40be48ab0e1ba6c1822fe4148a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkade/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/arkade/package.nix b/pkgs/by-name/ar/arkade/package.nix
index ea2dc512c404..10293a5390f4 100644
--- a/pkgs/by-name/ar/arkade/package.nix
+++ b/pkgs/by-name/ar/arkade/package.nix
@@ -50,6 +50,8 @@ buildGoModule (finalAttrs: {
       --fish <($out/bin/arkade completion fish)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/alexellis/arkade";
     description = "Open Source Kubernetes Marketplace";
