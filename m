From: "msdone" <103359349+msdone-lwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] any-listen: enable __structuredAttrs (NPV-166)
Date: Sun, 07 Jun 2026 04:15:25 +0000
Message-ID: <529016.patch.0c8c84d4fd69@nixpkgs.nixlore.dev>
In-Reply-To: <529016@nixpkgs.nixlore.dev>
References: <529016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529016/commits/0c8c84d4fd69d8f66fa7d77cbb7890d90f44b309
X-GitHub-Login: msdone-lwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any-listen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/any-listen/package.nix b/pkgs/by-name/an/any-listen/package.nix
index 0fbcc2e41543..a059d3ddc88a 100644
--- a/pkgs/by-name/an/any-listen/package.nix
+++ b/pkgs/by-name/an/any-listen/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "any-listen";
   version = "0.7.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "any-listen";
     repo = "any-listen-desktop";
