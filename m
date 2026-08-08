From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] eyewitness: remove unused pylev
Date: Sat, 08 Aug 2026 16:28:40 +0000
Message-ID: <550529.patch.d450ffea01fa@nixpkgs.nixlore.dev>
In-Reply-To: <550529@nixpkgs.nixlore.dev>
References: <550529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550529/commits/d450ffea01fa665082bfa89846a624ed2f886d47
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ey/eyewitness/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
index 744bb711ba95..882f4366cd32 100644
--- a/pkgs/by-name/ey/eyewitness/package.nix
+++ b/pkgs/by-name/ey/eyewitness/package.nix
@@ -35,7 +35,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       selenium
       fuzzywuzzy
       pyvirtualdisplay
-      pylev
       netaddr
       pydevtool
     ]
