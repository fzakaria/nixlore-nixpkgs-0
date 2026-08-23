From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] subfinder: add __structuredAttrs
Date: Sun, 23 Aug 2026 09:19:38 +0000
Message-ID: <555688.patch.8399fa1909d3@nixpkgs.nixlore.dev>
In-Reply-To: <555688@nixpkgs.nixlore.dev>
References: <555688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555688/commits/8399fa1909d34454ae1dea165d67c68e806edcac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subfinder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/su/subfinder/package.nix b/pkgs/by-name/su/subfinder/package.nix
index 1f0ceb8bb1ed..9b0ab5443c26 100644
--- a/pkgs/by-name/su/subfinder/package.nix
+++ b/pkgs/by-name/su/subfinder/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "subfinder";
   version = "2.15.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "subfinder";
