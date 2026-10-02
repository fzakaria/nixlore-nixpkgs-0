From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsolv: 0.7.39 -> 0.7.41
Date: Fri, 02 Oct 2026 04:52:26 +0000
Message-ID: <569293.patch.d456e280c711@nixpkgs.nixlore.dev>
In-Reply-To: <569293@nixpkgs.nixlore.dev>
References: <569293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569293/commits/d456e280c7112d4bca879b47b101313a686b9fb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsolv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsolv/package.nix b/pkgs/by-name/li/libsolv/package.nix
index 4e7ff8c5fc0b..c031b0e8a42f 100644
--- a/pkgs/by-name/li/libsolv/package.nix
+++ b/pkgs/by-name/li/libsolv/package.nix
@@ -18,14 +18,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.7.39";
+  version = "0.7.41";
   pname = "libsolv";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "libsolv";
     rev = finalAttrs.version;
-    hash = "sha256-nl1g1BKauSXV54xjO/1jDQMbr1WfycupR0CPqkgkzrA=";
+    hash = "sha256-MJ4qbA6ry90swKRLKr0dAOj93B48QhbyMYUvxgkR0Ss=";
   };
 
   cmakeFlags = [
