From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] adapta-backgrounds: modernize fetchFromGitHub usage
Date: Thu, 09 Apr 2026 16:40:11 +0000
Message-ID: <508358.patch.58b08bcd92fa@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/58b08bcd92fa2cbe8ec2c9645bb919abf53bcc60
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace `rev = version;` with `tag = version;`
- Switch from `sha256` → `hash` attribute.

Brings package in line with current Nixpkgs conventions.
---
 pkgs/by-name/ad/adapta-backgrounds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adapta-backgrounds/package.nix b/pkgs/by-name/ad/adapta-backgrounds/package.nix
index fa4669c443d2..94d51ec71bdd 100644
--- a/pkgs/by-name/ad/adapta-backgrounds/package.nix
+++ b/pkgs/by-name/ad/adapta-backgrounds/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "adapta-project";
     repo = "adapta-backgrounds";
     tag = finalAttrs.version;
-    sha256 = "04hmbmzf97rsii8gpwy3wkljy5xhxmlsl34d63s6hfy05knclydj";
+    hash = "sha256-snnK7CzAO2j0MI0MqmntsBcv6eTD8/tQjDqf5H5dFRI=";
   };
 
   strictDeps = true;
