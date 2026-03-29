From: "Marc Fournier" <marc@bl.uem.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] granted: point to release tag
Date: Sun, 29 Mar 2026 14:30:49 +0000
Message-ID: <504704.patch.ad3d3788cdee@nixpkgs.nixlore.dev>
In-Reply-To: <504704@nixpkgs.nixlore.dev>
References: <504704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504704/commits/ad3d3788cdee87ef3a9f7bb70d7b5f95c70a0005
X-GitHub-Login: mfournier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 pkgs/by-name/gr/granted/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 78ea0b092353..8bb3dfc49db5 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "fwdcloudsec";
     repo = "granted";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-/5JP6laC+k+O8GWSl1eo0slqzYzYB86UF3irDX6Z0iQ=";
   };
 
