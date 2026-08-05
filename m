From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-arch-lint: 1.16.0 -> 1.17.0
Date: Wed, 05 Aug 2026 07:27:56 +0000
Message-ID: <549420.patch.ee5f11ad659e@nixpkgs.nixlore.dev>
In-Reply-To: <549420@nixpkgs.nixlore.dev>
References: <549420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549420/commits/ee5f11ad659e638ba33f1d3babf0e4df9aa8ec93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-arch-lint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-arch-lint/package.nix b/pkgs/by-name/go/go-arch-lint/package.nix
index 3641ce73e098..c9ca9acf2b3f 100644
--- a/pkgs/by-name/go/go-arch-lint/package.nix
+++ b/pkgs/by-name/go/go-arch-lint/package.nix
@@ -14,13 +14,13 @@
 
 buildGo125Module (finalAttrs: {
   pname = "go-arch-lint";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "fe3dback";
     repo = "go-arch-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oEbHuwQOHWglYHDG8gOKndjl6avSwK4+GyQHOj76ojA=";
+    hash = "sha256-e6+1aX+pS1KHHfkY8YI+jJpx/eECuyPD0fuEPfTFREA=";
   };
 
   vendorHash = "sha256-2n7OjF4gl+qq9M5EtU0nmgWwRPZ3YvmLQDAgJ8w9S1M=";
