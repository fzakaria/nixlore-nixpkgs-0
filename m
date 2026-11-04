From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkman: enable structuredAttrs
Date: Wed, 04 Nov 2026 11:33:43 +0000
Message-ID: <583157.patch.0f5cc2528ca4@nixpkgs.nixlore.dev>
In-Reply-To: <583157@nixpkgs.nixlore.dev>
References: <583157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583157/commits/0f5cc2528ca4b1d1194ac46d9736ce96f4f74a2b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/darkman/package.nix b/pkgs/by-name/da/darkman/package.nix
index f19f78a56f31..2aa4a19e6182 100644
--- a/pkgs/by-name/da/darkman/package.nix
+++ b/pkgs/by-name/da/darkman/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "darkman";
   version = "2.3.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     owner = "WhyNotHugo";
     repo = "darkman";
