From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] gruppled-black-cursors: rev -> tag
Date: Wed, 05 Aug 2026 15:03:07 +0000
Message-ID: <549559.patch.6b838757af9e@nixpkgs.nixlore.dev>
In-Reply-To: <549559@nixpkgs.nixlore.dev>
References: <549559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549559/commits/6b838757af9ea78117b3ba2a3a2617b04af70275
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruppled-black-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gruppled-black-cursors/package.nix b/pkgs/by-name/gr/gruppled-black-cursors/package.nix
index bd0052da29e9..77163b442912 100644
--- a/pkgs/by-name/gr/gruppled-black-cursors/package.nix
+++ b/pkgs/by-name/gr/gruppled-black-cursors/package.nix
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nim65s";
     repo = "gruppled-cursors";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ejlgdogjIYevZvB23si6bEeU6qY7rWXflaUyVk5MzqU=";
   };
 
