From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubevela: 1.11.1 -> 1.11.2
Date: Sat, 28 Nov 2026 10:22:23 +0000
Message-ID: <594530.patch.707b91417513@nixpkgs.nixlore.dev>
In-Reply-To: <594530@nixpkgs.nixlore.dev>
References: <594530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594530/commits/707b914175134a53e48b00b93733a5284e4e1bea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubevela/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubevela/package.nix b/pkgs/by-name/ku/kubevela/package.nix
index f7a1df718e8a..529a9b6522b2 100644
--- a/pkgs/by-name/ku/kubevela/package.nix
+++ b/pkgs/by-name/ku/kubevela/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "kubevela";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "kubevela";
     repo = "kubevela";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L9hrNVgK8n/Ctqan6UeQLlQ/xmhI407WK6b1qeoVX/g=";
+    hash = "sha256-ubQxE2/ZPnkCHweMt4xV7AYxVcn++87rEhVZT1oKwxE=";
   };
 
-  vendorHash = "sha256-SLi/sLYzdzWoEyqgwEneEQ2i7c9BbWKH7lU5Ha/OQB4=";
+  vendorHash = "sha256-ONmaUfqtjNY0WWdtyUJdFFkFF/s4Zpbf5QzZ+NBsGjY=";
 
   ldflags = [
     "-s"
