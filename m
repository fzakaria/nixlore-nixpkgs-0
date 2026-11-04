From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmx2lua: enable structuredAttrs
Date: Wed, 04 Nov 2026 13:12:08 +0000
Message-ID: <583186.patch.2c8ecb59c252@nixpkgs.nixlore.dev>
In-Reply-To: <583186@nixpkgs.nixlore.dev>
References: <583186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583186/commits/2c8ecb59c25248d53b8a95d82efe201b5a2f8ced
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmx2lua/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tm/tmx2lua/package.nix b/pkgs/by-name/tm/tmx2lua/package.nix
index e5382ab52b2b..6d9f19bec4bc 100644
--- a/pkgs/by-name/tm/tmx2lua/package.nix
+++ b/pkgs/by-name/tm/tmx2lua/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "tmx2lua";
   version = "1.0.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "hawkthorne";
     repo = "tmx2lua";
