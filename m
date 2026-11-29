From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-rice: enable structuredAttrs
Date: Sun, 29 Nov 2026 01:31:22 +0000
Message-ID: <594833.patch.00c4e43be971@nixpkgs.nixlore.dev>
In-Reply-To: <594833@nixpkgs.nixlore.dev>
References: <594833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594833/commits/00c4e43be9712c6f7c05e24f14c37d1498e61513
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-rice/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/go-rice/package.nix b/pkgs/by-name/go/go-rice/package.nix
index d7489a5413ba..690d2f6374df 100644
--- a/pkgs/by-name/go/go-rice/package.nix
+++ b/pkgs/by-name/go/go-rice/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "go-rice";
   version = "1.0.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "GeertJohan";
     repo = "go.rice";
