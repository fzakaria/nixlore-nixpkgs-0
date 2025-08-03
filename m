From: "dudeami0" <dudeami0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed linting issues
Date: Sun, 03 Aug 2025 03:06:53 +0000
Message-ID: <430521.patch.146bea383da8@nixpkgs.nixlore.dev>
In-Reply-To: <430521@nixpkgs.nixlore.dev>
References: <430521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430521/commits/146bea383da8227d5d86c7f0b23e28b2b50be01c
X-GitHub-Login: dudeami0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidc-agent/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
index 332feb9dc1e4..8646bd831025 100644
--- a/pkgs/by-name/oi/oidc-agent/package.nix
+++ b/pkgs/by-name/oi/oidc-agent/package.nix
@@ -69,4 +69,3 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
   };
 }
-
