From: "Carsen Klock" <carsenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/by-name/ma/mactop/package.nix
Date: Wed, 07 Jan 2026 09:59:03 +0000
Message-ID: <477686.patch.9c2f38be72dc@nixpkgs.nixlore.dev>
In-Reply-To: <477686@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686/commits/9c2f38be72dc8fa4e87a3c77a4cead99a3bb0a58
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
 pkgs/by-name/ma/mactop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 2c203c91f3cb..64d2e8d21a4a 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "metaspartan";
     repo = "mactop";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-J+ebxVV5aNTz0qtBkd8G4NX0EB7wWkWIIzS0h/jvQWI=";
   };
 
