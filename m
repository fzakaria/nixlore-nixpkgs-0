From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yq-go: enable structuredAttrs
Date: Sat, 28 Nov 2026 22:41:34 +0000
Message-ID: <594761.patch.ddf10d298d3c@nixpkgs.nixlore.dev>
In-Reply-To: <594761@nixpkgs.nixlore.dev>
References: <594761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594761/commits/ddf10d298d3ce64f219fb30db357ab7b6ff88219
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yq-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
index 9c4419863139..f6ab56582e7d 100644
--- a/pkgs/by-name/yq/yq-go/package.nix
+++ b/pkgs/by-name/yq/yq-go/package.nix
@@ -13,6 +13,8 @@ buildGoModule (finalAttrs: {
   pname = "yq-go";
   version = "4.54.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mikefarah";
     repo = "yq";
