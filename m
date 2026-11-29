From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-bindata: enable structuredAttrs
Date: Sun, 29 Nov 2026 00:15:28 +0000
Message-ID: <594804.patch.aa06fe0b98e6@nixpkgs.nixlore.dev>
In-Reply-To: <594804@nixpkgs.nixlore.dev>
References: <594804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594804/commits/aa06fe0b98e67469941193c5023a643cd83e7fc2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-bindata/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/go-bindata/package.nix b/pkgs/by-name/go/go-bindata/package.nix
index c50b6d6b5b41..1ba61c8b9705 100644
--- a/pkgs/by-name/go/go-bindata/package.nix
+++ b/pkgs/by-name/go/go-bindata/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "go-bindata";
   version = "4.0.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kevinburke";
     repo = "go-bindata";
