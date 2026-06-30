From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signls: 0.7.1 -> 0.9.0
Date: Tue, 30 Jun 2026 00:16:01 +0000
Message-ID: <536847.patch.63cd57e2b91d@nixpkgs.nixlore.dev>
In-Reply-To: <536847@nixpkgs.nixlore.dev>
References: <536847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536847/commits/63cd57e2b91d7e2dc7a06d1c4cc7938b6fcd282a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/signls/package.nix b/pkgs/by-name/si/signls/package.nix
index 043d6aca1cbc..f663d02c6670 100644
--- a/pkgs/by-name/si/signls/package.nix
+++ b/pkgs/by-name/si/signls/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "signls";
-  version = "0.7.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "emprcl";
     repo = "signls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fITsfMgMdv6zW4KEmteCYQdm2NfI2RLbrW44KOwtLOg=";
+    hash = "sha256-w/Au7sHh1wvDWHuVx7ClCFnXj8hG7UooZv5MDBNauz0=";
   };
 
   buildInputs = [
     alsa-lib
   ];
 
-  vendorHash = "sha256-reNMOb8QRJ+nMa7S2aM/f8wur0yeMDks2b6Skh6uTQQ=";
+  vendorHash = "sha256-kr/S+iO0fHTF3KM3nMdGtFhFIkxkpQOZRHFWcXNTvJk=";
 
   ldflags = [
     "-s"
