From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] alot: remove disabled
Date: Fri, 15 Aug 2025 07:32:56 +0000
Message-ID: <433918.patch.b6d7b2296d03@nixpkgs.nixlore.dev>
In-Reply-To: <433918@nixpkgs.nixlore.dev>
References: <433918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433918/commits/b6d7b2296d03232d4ff3f97ec80a5716c6e6a1e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alot/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
index 753ef96c167e..720f5c42bf72 100644
--- a/pkgs/by-name/al/alot/package.nix
+++ b/pkgs/by-name/al/alot/package.nix
@@ -23,8 +23,6 @@ buildPythonApplication rec {
     "man"
   ];
 
-  disabled = !isPy3k;
-
   src = fetchFromGitHub {
     owner = "pazz";
     repo = "alot";
