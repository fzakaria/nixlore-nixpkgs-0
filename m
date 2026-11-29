From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobroute: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:06:53 +0000
Message-ID: <595272.patch.2599bb6baf02@nixpkgs.nixlore.dev>
In-Reply-To: <595272@nixpkgs.nixlore.dev>
References: <595272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595272/commits/2599bb6baf02ca73a842e0d72a682cd228bf3b12
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobroute/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
index a2ae4e7a86f6..4b4821967f4f 100644
--- a/pkgs/by-name/mo/mobroute/package.nix
+++ b/pkgs/by-name/mo/mobroute/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "mobroute";
   version = "0.10.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromSourcehut {
     owner = "~mil";
     repo = "mobroute";
