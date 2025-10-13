From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: don't enable modprobe plugin by default
Date: Mon, 13 Oct 2025 14:32:15 +0000
Message-ID: <451686.patch.a7f9a42cfea6@nixpkgs.nixlore.dev>
In-Reply-To: <451686@nixpkgs.nixlore.dev>
References: <451686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451686/commits/a7f9a42cfea66fb61f8c1b5e009bf75fef70b969
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index 0993428521b1..a5cf42193cf3 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--localstatedir=/var"
 
     # tweak default plugin list
-    "--enable-modprobe-plugin=yes"
     "--enable-modules-load-plugin=yes"
     "--enable-hotplug-plugin=no"
 
