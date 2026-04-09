From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] netcoredbg: migrate from rev to tag
Date: Thu, 09 Apr 2026 16:41:19 +0000
Message-ID: <508358.patch.a81db792673a@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/a81db792673a9de7a8e48c10ded308182a692393
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcoredbg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
index cbfac3b69565..274bce836a88 100644
--- a/pkgs/by-name/ne/netcoredbg/package.nix
+++ b/pkgs/by-name/ne/netcoredbg/package.nix
@@ -31,7 +31,7 @@ let
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "netcoredbg";
-    rev = version;
+    tag = version;
     name = pname;
     inherit hash;
   };
