From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numr: 0.8.0 -> 0.9.0
Date: Fri, 30 Oct 2026 14:02:14 +0000
Message-ID: <580993.patch.9d0c5c3eed5a@nixpkgs.nixlore.dev>
In-Reply-To: <580993@nixpkgs.nixlore.dev>
References: <580993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580993/commits/9d0c5c3eed5a57a13e84d2abce3245f7580c39cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index ec39c8f92b48..82558c415878 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "numr";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "nasedkinpv";
     repo = "numr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0xBGWArMnn1H9DaVW0QYA6bT3U1/yIHqSeBm4kRu9HY=";
+    hash = "sha256-XhlJ3YhOJly/DknfifYriDzXfT/2Ii/S5uvACfjz7H8=";
   };
 
-  cargoHash = "sha256-jZzJG2/xEaisi4lXvVwSIcKwdraYi7FhL3AxdnagFb4=";
+  cargoHash = "sha256-BVoFMDBCCZ9XYXOrT/nOFnqGOYqXC5omT3nYvoHUAAA=";
 
   checkFlags = [
     # Skip tests that require network access
