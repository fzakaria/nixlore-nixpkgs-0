From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add nielmin
Date: Wed, 01 Jul 2026 22:28:24 +0000
Message-ID: <537604.patch.af21a2ddd930@nixpkgs.nixlore.dev>
In-Reply-To: <537604@nixpkgs.nixlore.dev>
References: <537604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537604/commits/af21a2ddd930a41f98bfafa92106ef90e86589a4
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index e5d89fa8d42c..3aeed1e5647e 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -7,6 +7,7 @@
 buildGoModule (finalAttrs: {
   pname = "gopodder";
   version = "1.2.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
