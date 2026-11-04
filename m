From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openstack-rs: enable __structuredAttrs
Date: Wed, 04 Nov 2026 17:24:11 +0000
Message-ID: <583248.patch.5d47a027c3ff@nixpkgs.nixlore.dev>
In-Reply-To: <583248@nixpkgs.nixlore.dev>
References: <583248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583248/commits/5d47a027c3ff2b6bceb15b105b0fc41f3f70fb72
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openstack-rs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openstack-rs/package.nix b/pkgs/by-name/op/openstack-rs/package.nix
index faa81b1dddad..b6ecd77fb232 100644
--- a/pkgs/by-name/op/openstack-rs/package.nix
+++ b/pkgs/by-name/op/openstack-rs/package.nix
@@ -14,6 +14,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openstack-rs";
   version = "0.14.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gtema";
