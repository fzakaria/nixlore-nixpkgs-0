From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowrap: 1.4.3 -> 1.5.0
Date: Sat, 24 Oct 2026 18:29:13 +0000
Message-ID: <578421.patch.fd3a81857a96@nixpkgs.nixlore.dev>
In-Reply-To: <578421@nixpkgs.nixlore.dev>
References: <578421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578421/commits/fd3a81857a96c59a8fb0bc8030ce0971474eed2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowrap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gowrap/package.nix b/pkgs/by-name/go/gowrap/package.nix
index 366e1bfbd37d..df84afa3a5be 100644
--- a/pkgs/by-name/go/gowrap/package.nix
+++ b/pkgs/by-name/go/gowrap/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gowrap";
-  version = "1.4.3";
+  version = "1.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "hexdigest";
     repo = "gowrap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VIb1jxoLKDUXcm7SK0AlEF7+rR0Tsry0vMdU8KBp0cU=";
+    hash = "sha256-aeyrz8gF6IAr9DZvB2ei7NKPJiIgCK/t+Hf/hkpIU6g=";
   };
 
-  vendorHash = "sha256-mjz+nJNl3csr/gAw7aF6D/phESZvqR4uXyGuOCXeKlA=";
+  vendorHash = "sha256-J3aqbOrfaJth0kCm1lucYdwLZh2lNuGG9D+hPzqYq10=";
 
   subPackages = [ "cmd/gowrap" ];
 
