From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] nixos-vars: remove unused arg
Date: Wed, 29 Jul 2026 18:52:25 +0000
Message-ID: <547171.patch.5606de06cf22@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5606de06cf2231e7479ef98a638106b0868f46ee
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really need to squash these...
---
 pkgs/by-name/ni/nixos-vars/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 080294f0d470..5d11f802eb18 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -5,7 +5,6 @@
   python3,
   python3Packages,
   ruff,
-  age,
   makeWrapper,
   bubblewrap,
 }:
