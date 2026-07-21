From: "Tarek-L" <tarek.laib24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] logo-ls-modernized: remove unnecessary rec
Date: Tue, 21 Jul 2026 10:50:03 +0000
Message-ID: <544141.patch.ce775341f7a9@nixpkgs.nixlore.dev>
In-Reply-To: <544141@nixpkgs.nixlore.dev>
References: <544141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544141/commits/ce775341f7a9231ec9d9142843e463cec2f52350
X-GitHub-Login: Tarek-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logo-ls-modernized/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logo-ls-modernized/package.nix b/pkgs/by-name/lo/logo-ls-modernized/package.nix
index 22b0f98e9d72..42ba9ebd9a18 100644
--- a/pkgs/by-name/lo/logo-ls-modernized/package.nix
+++ b/pkgs/by-name/lo/logo-ls-modernized/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "logo-ls-modernized";
   version = "1.3.7";
 
