From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] immichframe: use `tag` instead of `rev`
Date: Sat, 25 Apr 2026 20:40:03 +0000
Message-ID: <513463.patch.68872307f176@nixpkgs.nixlore.dev>
In-Reply-To: <513463@nixpkgs.nixlore.dev>
References: <513463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513463/commits/68872307f176046b55d171e7518753e385662462
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immichframe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
index e7814daea7fb..85e12a626778 100644
--- a/pkgs/by-name/im/immichframe/package.nix
+++ b/pkgs/by-name/im/immichframe/package.nix
@@ -15,7 +15,7 @@ let
   src = fetchFromGitHub {
     owner = "immichFrame";
     repo = "immichFrame";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-b8hfzNZJz9XCRO4UfzwK5OsrgqV2F5wnZlRH7h3Eo9Q=";
   };
 
