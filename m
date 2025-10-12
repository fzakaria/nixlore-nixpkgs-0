From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] packages-config.nix: disallow packageset variants
Date: Sun, 12 Oct 2025 18:34:30 +0000
Message-ID: <451424.patch.b590506a4421@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424/commits/b590506a4421e38eac63b29793f30f08aac9d622
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/packages-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index cb09d08eed98..afa74ac4eec1 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -2,6 +2,7 @@
 {
   # Ensures no aliases are in the results.
   allowAliases = false;
+  allowVariants = false;
 
   # Enable recursion into attribute sets that nix-env normally doesn't look into
   # so that we can get a more complete picture of the available packages for the
