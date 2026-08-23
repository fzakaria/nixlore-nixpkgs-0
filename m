From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] naabu: add __structuredAttrs
Date: Sun, 23 Aug 2026 08:41:46 +0000
Message-ID: <555677.patch.33eba10dc8c1@nixpkgs.nixlore.dev>
In-Reply-To: <555677@nixpkgs.nixlore.dev>
References: <555677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555677/commits/33eba10dc8c1fbff91070d68b3ad717612b777df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naabu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/naabu/package.nix b/pkgs/by-name/na/naabu/package.nix
index b6b928f77cb5..6482e94c20b2 100644
--- a/pkgs/by-name/na/naabu/package.nix
+++ b/pkgs/by-name/na/naabu/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "naabu";
   version = "2.6.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "naabu";
