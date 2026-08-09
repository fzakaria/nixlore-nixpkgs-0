From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.puma: 7.1.0 -> 7.2.1
Date: Sun, 09 Aug 2026 13:27:57 +0000
Message-ID: <550788.patch.eca5b84a97d4@nixpkgs.nixlore.dev>
In-Reply-To: <550788@nixpkgs.nixlore.dev>
References: <550788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550788/commits/eca5b84a97d4c5230650fcd369d524c94747f0c3
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/puma/puma/releases/tag/v7.2.1

Fixes CVE-2026-47736 and CVE-2026-47737.

Not-cherry-picked-because: release-26.05 stays on Puma 7 due to Puma 8 breaking changes
Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index f5fbb3d223f7..eade5217826f 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3552,10 +3552,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pa9zpr51kqnsq549p6apvnr95s9flx6bnwqii24s8jg2b5i0p74";
+      sha256 = "1c0l2jb2d75zdw7diqhh6sciwlxcwfacshp107af0cnmmff0xgyp";
       type = "gem";
     };
-    version = "7.1.0";
+    version = "7.2.1";
   };
   pwntools = {
     dependencies = [
