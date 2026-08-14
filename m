From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cni-plugin-flannel: update source hash
Date: Fri, 14 Aug 2026 08:43:06 +0000
Message-ID: <552589.patch.b5fd952888bb@nixpkgs.nixlore.dev>
In-Reply-To: <552589@nixpkgs.nixlore.dev>
References: <552589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552589/commits/b5fd952888bbc7a13b05a0cf8964b0fd8eae4d89
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved the v1.9.1-flannel3 tag on 2026-08-07. It now points at
flannel-io/cni-plugin@b380f201, one commit past what was tagged the day
before.
---
 pkgs/by-name/cn/cni-plugin-flannel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cn/cni-plugin-flannel/package.nix b/pkgs/by-name/cn/cni-plugin-flannel/package.nix
index 849b9fa6ac28..e2074ea85f13 100644
--- a/pkgs/by-name/cn/cni-plugin-flannel/package.nix
+++ b/pkgs/by-name/cn/cni-plugin-flannel/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "flannel-io";
     repo = "cni-plugin";
     rev = "v${version}";
-    sha256 = "sha256-MPR8Nu+EZ/P+xSeEig6EmQVG0qaGt6g6/Fe3jIz1fqU=";
+    sha256 = "sha256-lYn9qDmUn8g3nnD4wQqyzKjd/lPXqoER5nZuY0sVK0s=";
   };
 
   vendorHash = "sha256-JTy9MsTyWvnqtRH0hzezYwgB23mfG7KtI9OmynpcESM=";
