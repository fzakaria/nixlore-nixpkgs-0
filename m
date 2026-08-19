From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shelfmark: add missing dependencies
Date: Wed, 19 Aug 2026 16:34:50 +0000
Message-ID: <554363.patch.582b770b06d7@nixpkgs.nixlore.dev>
In-Reply-To: <554363@nixpkgs.nixlore.dev>
References: <554363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554363/commits/582b770b06d71dc0eb84717095ab62c15d0cab38
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index a554d11ec60c..8047c44d6a1f 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -35,6 +35,8 @@ let
     transmission-rpc
     authlib
     apprise
+    httpx
+    h2
   ];
 
   version = "1.3.9";
