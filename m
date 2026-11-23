From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aucatctl: enable strictDeps
Date: Mon, 23 Nov 2026 14:20:32 +0000
Message-ID: <592143.patch.671c7ee9ae4a@nixpkgs.nixlore.dev>
In-Reply-To: <592143@nixpkgs.nixlore.dev>
References: <592143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592143/commits/671c7ee9ae4adf3afc6c109e621d8a0db2d255ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aucatctl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/aucatctl/package.nix b/pkgs/by-name/au/aucatctl/package.nix
index 38429f3a268b..bc6e67c50e42 100644
--- a/pkgs/by-name/au/aucatctl/package.nix
+++ b/pkgs/by-name/au/aucatctl/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!isBSDLike) libbsd;
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "man"
