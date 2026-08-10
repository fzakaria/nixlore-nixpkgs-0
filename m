From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitmagnet: 0.10.0 -> 0.10.1
Date: Mon, 10 Aug 2026 06:17:20 +0000
Message-ID: <551017.patch.6e2fa555c580@nixpkgs.nixlore.dev>
In-Reply-To: <551017@nixpkgs.nixlore.dev>
References: <551017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551017/commits/6e2fa555c5809270efe17afe9579f17a69ccf010
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitmagnet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitmagnet/package.nix b/pkgs/by-name/bi/bitmagnet/package.nix
index 324aaf325b02..2cfb2829d205 100644
--- a/pkgs/by-name/bi/bitmagnet/package.nix
+++ b/pkgs/by-name/bi/bitmagnet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "bitmagnet";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "bitmagnet-io";
     repo = "bitmagnet";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KgpKpnOVtS3VoIqKhIzDvbdR54M014tQj2/ufhWMZDo=";
+    hash = "sha256-lnYoJbqE936IR8MJZT3ETR4pKuVNjgmfQEa6wK7HEEU=";
   };
 
-  vendorHash = "sha256-Scper1eR6I4pCXus/jytSpW8a1omg7sJIPvOn3jYcLM=";
+  vendorHash = "sha256-9qvBVCSvHdS2K9Soly9CVu/HoxXclw444WWEWYTlOJM=";
 
   subPackages = [ "." ];
 
