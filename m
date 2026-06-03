From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] ruby: ruby_3_4 -> ruby_4_0
Date: Wed, 03 Jun 2026 06:03:41 +0000
Message-ID: <527421.patch.a3c7c85c6314@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/a3c7c85c6314b0613e0b5d0708a2b13d3ed3d671
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 1 +
 pkgs/top-level/all-packages.nix                   | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea514d99ae0e..aea0d56e0d6e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -5,6 +5,7 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - The default PostgreSQL version for new NixOS installations (i.e. with `system.stateVersion >= 26.11`) is v18.
+- Ruby now defaults to 4.0. For more information, see the [official Ruby 4.0.0 release notes](https://www.ruby-lang.org/en/news/2025/12/25/ruby-4-0-0-released/).
 
 - The {file}`nixexprs.tar.xz` tarball will be discontinued together with Nixpkgs
   27.05 after 2027-12-31. Migrate to the {file}`nixexprs.tar.zst` tarball
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1962edb5fad5..9e7ff671ef65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4463,8 +4463,8 @@ with pkgs;
     ruby_4_0
     ;
 
-  ruby = ruby_3_4;
-  rubyPackages = rubyPackages_3_4;
+  ruby = ruby_4_0;
+  rubyPackages = rubyPackages_4_0;
 
   rubyPackages_3_4 = recurseIntoAttrs ruby_3_4.gems;
   rubyPackages_4_0 = recurseIntoAttrs ruby_4_0.gems;
