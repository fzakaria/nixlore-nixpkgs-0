From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracexec: 0.13.1 -> 0.16.1
Date: Fri, 17 Oct 2025 08:11:30 +0000
Message-ID: <452856.patch.7b581812d59d@nixpkgs.nixlore.dev>
In-Reply-To: <452856@nixpkgs.nixlore.dev>
References: <452856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452856/commits/7b581812d59d72aaa3024614374ffcbc3e81a93e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracexec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
index 27e43929963f..1def5f3450d9 100644
--- a/pkgs/by-name/tr/tracexec/package.nix
+++ b/pkgs/by-name/tr/tracexec/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tracexec";
-  version = "0.13.1";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "kxxt";
