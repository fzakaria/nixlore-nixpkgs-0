From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] protoc-gen-twirp_swagger: fix version date
Date: Fri, 07 Aug 2026 01:26:22 +0000
Message-ID: <550063.patch.a170efc55d89@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/a170efc55d89f7db4a43830ac0e22e0a8c5611ce
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elliots/protoc-gen-twirp_swagger/commit/f21ef47d69e37c1602a7fb26146de05c092d30b6 was made at 2020-05-02
---
 pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix b/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix
index 41ca963090f1..918b9d99bbf6 100644
--- a/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "protoc-gen-twirp_swagger";
-  version = "0-unstable-2021-03-29";
+  version = "0-unstable-2020-05-02";
 
   src = fetchFromGitHub {
     owner = "elliots";
