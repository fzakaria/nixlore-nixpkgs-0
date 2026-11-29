From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasel: enable structuredAttrs
Date: Sun, 29 Nov 2026 00:00:36 +0000
Message-ID: <594796.patch.7b53978a6d79@nixpkgs.nixlore.dev>
In-Reply-To: <594796@nixpkgs.nixlore.dev>
References: <594796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594796/commits/7b53978a6d799602a4aaf96dbeba311146855b5a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
index ea328179b371..d6b06a6f5722 100644
--- a/pkgs/by-name/da/dasel/package.nix
+++ b/pkgs/by-name/da/dasel/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "dasel";
   version = "3.11.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "TomWright";
     repo = "dasel";
