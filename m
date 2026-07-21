From: "Tarek-L" <tarek.laib24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] logo-ls-modernized: enable structured attrs
Date: Tue, 21 Jul 2026 10:50:04 +0000
Message-ID: <544141.patch.0406fa92943d@nixpkgs.nixlore.dev>
In-Reply-To: <544141@nixpkgs.nixlore.dev>
References: <544141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544141/commits/0406fa92943d51f965064e92e163cb41fceaad2a
X-GitHub-Login: Tarek-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logo-ls-modernized/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/logo-ls-modernized/package.nix b/pkgs/by-name/lo/logo-ls-modernized/package.nix
index 42ba9ebd9a18..63c693000de2 100644
--- a/pkgs/by-name/lo/logo-ls-modernized/package.nix
+++ b/pkgs/by-name/lo/logo-ls-modernized/package.nix
@@ -7,6 +7,7 @@
 buildGoModule {
   pname = "logo-ls-modernized";
   version = "1.3.7";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "orhnk";
