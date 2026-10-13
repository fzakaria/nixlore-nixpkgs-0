From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] empire-compiler: 2.0.2 -> 2.0.3
Date: Tue, 13 Oct 2026 10:56:52 +0000
Message-ID: <573558.patch.acdde913c051@nixpkgs.nixlore.dev>
In-Reply-To: <573558@nixpkgs.nixlore.dev>
References: <573558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573558/commits/acdde913c051bbb65a1618e8d6e058706df138ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/empire-compiler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
index 9ddb8dff2123..00c8ffea33f2 100644
--- a/pkgs/by-name/em/empire-compiler/package.nix
+++ b/pkgs/by-name/em/empire-compiler/package.nix
@@ -9,7 +9,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "empire-compiler";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "bc-security";
