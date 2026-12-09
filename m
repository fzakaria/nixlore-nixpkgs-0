From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humioctl: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:32:58 +0000
Message-ID: <599942.patch.35d913c3243a@nixpkgs.nixlore.dev>
In-Reply-To: <599942@nixpkgs.nixlore.dev>
References: <599942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599942/commits/35d913c3243ad00ced2a70f02d04b89367b6c609
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/humioctl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hu/humioctl/package.nix b/pkgs/by-name/hu/humioctl/package.nix
index 1d0278ea7edc..144492634db2 100644
--- a/pkgs/by-name/hu/humioctl/package.nix
+++ b/pkgs/by-name/hu/humioctl/package.nix
@@ -33,6 +33,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/humioctl completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/humio/cli";
     description = "CLI for managing and sending data to Humio";
