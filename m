From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trillian: 1.8.0 -> 1.8.1
Date: Tue, 08 Dec 2026 15:51:24 +0000
Message-ID: <599398.patch.72abb744a9a8@nixpkgs.nixlore.dev>
In-Reply-To: <599398@nixpkgs.nixlore.dev>
References: <599398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599398/commits/72abb744a9a8d5f315e1aff50b47346bd2e5cdd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trillian/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trillian/package.nix b/pkgs/by-name/tr/trillian/package.nix
index dbe68e0e70a2..f472ae9a07ae 100644
--- a/pkgs/by-name/tr/trillian/package.nix
+++ b/pkgs/by-name/tr/trillian/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "trillian";
-  version = "1.8.0";
-  vendorHash = "sha256-Xr6qRnJmsDvWD3F6quECu+icYsSUM+I87OO099xfflM=";
+  version = "1.8.1";
+  vendorHash = "sha256-l9C+Lfjet3+KtAqWMk0Phzmxme0Au0fXnWYifKy1cdQ=";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "trillian";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5pq2bvTujaxl7W+JswFYP1fbcV5Yd2uOqFRctiIpMv8=";
+    sha256 = "sha256-7Ix6vJmz7oKO25flL5BR/KiyuAwY3mOLEvwoIuNVH/0=";
   };
 
   subPackages = [
