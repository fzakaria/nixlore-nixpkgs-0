From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cortex-tools: enable structuredAttrs
Date: Wed, 04 Nov 2026 11:20:30 +0000
Message-ID: <583150.patch.0e93d459fcfb@nixpkgs.nixlore.dev>
In-Reply-To: <583150@nixpkgs.nixlore.dev>
References: <583150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583150/commits/0e93d459fcfb7295f3af3111d9f6887596d9c8ca
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cortex-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
index b70a6e9ea5d1..47ea8124ab8e 100644
--- a/pkgs/by-name/co/cortex-tools/package.nix
+++ b/pkgs/by-name/co/cortex-tools/package.nix
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "cortex-tools";
   version = "0.21.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cortexproject";
     repo = "cortex-tools";
