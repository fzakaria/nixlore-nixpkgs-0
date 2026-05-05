From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollama: v2.0.4 -> 2.0.4
Date: Tue, 05 May 2026 02:52:47 +0000
Message-ID: <516716.patch.d323de43f000@nixpkgs.nixlore.dev>
In-Reply-To: <516716@nixpkgs.nixlore.dev>
References: <516716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516716/commits/d323de43f0004901a71848f11c7c93222347cb15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gollama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
index 20c7bc55728b..b1ff1574cd1e 100644
--- a/pkgs/by-name/go/gollama/package.nix
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gollama";
-  version = "v2.0.4";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "sammcj";
